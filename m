From: =?utf-8?q?=E9=AA=91=E5=A3=AB=E5=A7=AC?= <2067834160@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/comfyui: add declarative custom node support
Date: Fri, 07 Aug 2026 06:00:42 +0000
Message-ID: <550095.patch.ed133d855e6c@nixpkgs.nixlore.dev>
In-Reply-To: <550095@nixpkgs.nixlore.dev>
References: <550095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550095/commits/ed133d855e6c00d5e882ff2840ad10f89fe2fed1
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2705.section.md   |  2 +
 nixos/modules/services/misc/comfyui.nix       | 92 ++++++++++++++++++-
 pkgs/by-name/co/comfyui/build-custom-node.nix | 59 ++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 152 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/co/comfyui/build-custom-node.nix

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 805eb4ed11e9..7aa1c6f874ac 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -37,6 +37,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- [`services.comfyui.customNodes`](#opt-services.comfyui.customNodes) can be used to declaratively install ComfyUI custom nodes from `pkgs.comfyui-custom-nodes`.
+
 - Cinnamon has been updated to 6.8, please check the [upstream announcement](https://www.linuxmint.com/rel_adrien_whatsnew.php) for more details.
   - The software rendering session (cinnamon2d) has been removed.
   - `clockenstein` replaces `gnome-calendar`, `unfold` replaces `file-roller`, `velocitty` replaces `gnome-terminal`, and `cinnamon-screenshot` replaces `gnome-screenshot`.
diff --git a/nixos/modules/services/misc/comfyui.nix b/nixos/modules/services/misc/comfyui.nix
index b7ecede1abd4..f49ee1a426cb 100644
--- a/nixos/modules/services/misc/comfyui.nix
+++ b/nixos/modules/services/misc/comfyui.nix
@@ -10,8 +10,17 @@ let
   # By default a StateDirectory is used; anything else needs its own directory and a hole in the unit's mount namespace.
   isDefaultDataDir = cfg.dataDir == "/var/lib/comfyui";
 
+  # Resolve custom node dependencies against the final ComfyUI Python set.
+  # This keeps e.g. torch and cudaPackages consistent with the server rather
+  # than pulling a second copy from a separate `python3Packages` instance.
   package = cfg.package.override (oldArgs: {
-    extraPackages = ps: (oldArgs.extraPackages or (_: [ ]) ps) ++ cfg.extraPackages ps;
+    extraPackages =
+      ps:
+      lib.unique (
+        (oldArgs.extraPackages or (_: [ ])) ps
+        ++ cfg.extraPackages ps
+        ++ lib.concatMap (node: (node.passthru.comfyui.pythonDeps or (_: [ ])) ps) cfg.customNodes
+      );
   });
 
   modelDrvs = map (m: {
@@ -26,6 +35,31 @@ let
       ln -sn ${lib.escapeShellArg "${x.drv}"} ${lib.escapeShellArg "${cfg.dataDir}/models/${p}/${x.m.name}"}
     '') x.m.installPaths
   ) modelDrvs;
+
+  customNodeName =
+    node:
+    let
+      name = node.passthru.comfyui.installName or null;
+    in
+    if name == null then node.pname else name;
+
+  customNodeNames = map customNodeName cfg.customNodes;
+
+  customNodeSymlinks = lib.concatMapStringsSep "\n" (
+    node:
+    let
+      name = customNodeName node;
+      target = "${cfg.dataDir}/custom_nodes/${name}";
+    in
+    ''
+      target=${lib.escapeShellArg target}
+      if [[ -e "$target" || -L "$target" ]]; then
+        echo "ComfyUI custom node name collision: $target" >&2
+        exit 1
+      fi
+      ln -sn -- ${lib.escapeShellArg (toString node)} "$target"
+    ''
+  ) cfg.customNodes;
 in
 {
   options = {
@@ -151,6 +185,31 @@ in
         '';
       };
 
+      customNodes = lib.mkOption {
+        type = lib.types.listOf (
+          lib.types.addCheck lib.types.package (p: p.passthru.comfyui.isCustomNode or false)
+          // {
+            name = "comfyui-custom-node";
+            description = "package with passthru.comfyui.isCustomNode = true";
+          }
+        );
+        default = [ ];
+        example = lib.literalExpression ''
+          with pkgs.comfyui-custom-nodes; [ comfyui-crystools ]
+        '';
+        description = ''
+          ComfyUI custom node packages to link into `''${services.comfyui.dataDir}/custom_nodes`.
+
+          Each package is expected to provide `passthru.comfyui.isCustomNode = true` and a source tree at its output root.
+          The optional `passthru.comfyui.installName` controls the directory name below `custom_nodes`;
+          it defaults to the package's `pname`.
+          Python dependencies declared through `passthru.comfyui.pythonDeps` are added to ComfyUI's Python environment.
+
+          Manually installed custom nodes are left untouched.
+          If a declared node would overwrite an existing file, directory or symlink, the service refuses to start.
+        '';
+      };
+
       extraPackages = lib.mkOption {
         type = lib.types.functionTo (lib.types.listOf lib.types.package);
         default = _: [ ];
@@ -161,14 +220,28 @@ in
         description = ''
           List of packages to add to ComfyUI's Python environment.
 
-          A popular example is `python3Packages.comfyui-manager` for installing and
-          managing custom nodes from within ComfyUI.
+          A popular example is `python3Packages.comfyui-manager` for installing and managing custom nodes from within ComfyUI.
+          Add `--enable-manager` to `services.comfyui.extraArgs` to load it.
         '';
       };
     };
   };
 
   config = lib.mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = lib.all (
+          name:
+          lib.isString name && builtins.match "[A-Za-z0-9._-]+" name != null && name != "." && name != ".."
+        ) customNodeNames;
+        message = "services.comfyui.customNodes: installName must be a single path component (letters, digits, '.', '_' or '-').";
+      }
+      {
+        assertion = lib.length customNodeNames == lib.length (lib.unique customNodeNames);
+        message = "services.comfyui.customNodes: installName values must be unique.";
+      }
+    ];
+
     services.comfyui.extraArgs = lib.mkBefore [
       "--base-directory=${cfg.dataDir}"
       "--database-url=sqlite:///${cfg.dataDir}/user/comfyui.db"
@@ -207,6 +280,19 @@ in
 
         # Rebuild model symlinks
         ${modelSymlinks}
+
+        mkdir -p "${cfg.dataDir}/custom_nodes"
+
+        # Remove only the links managed by this module, and only at the top level.
+        # A manual node may contain its own symlinks into the store, so do not recurse.
+        while IFS= read -r -d "" link; do
+          if [[ "$(readlink "$link")" == ${lib.escapeShellArg builtins.storeDir}/* ]]; then
+            rm "$link"
+          fi
+        done < <(find "${cfg.dataDir}/custom_nodes" -mindepth 1 -maxdepth 1 -type l -print0)
+
+        # Rebuild custom node symlinks; refuse to overwrite manually installed nodes.
+        ${customNodeSymlinks}
       '';
 
       serviceConfig = {
diff --git a/pkgs/by-name/co/comfyui/build-custom-node.nix b/pkgs/by-name/co/comfyui/build-custom-node.nix
new file mode 100644
index 000000000000..be06a5bb55f6
--- /dev/null
+++ b/pkgs/by-name/co/comfyui/build-custom-node.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenvNoCC,
+}:
+
+# ComfyUI loads custom nodes by adding a directory below `custom_nodes/` to
+# `sys.path` and importing its `__init__.py`.  Keep the source tree intact at
+# `$out` instead of installing it into `site-packages`; the NixOS module links
+# `$out` into the data directory.
+#
+# `pythonDeps` is deliberately a function instead of `propagatedBuildInputs`:
+# it is resolved against the final ComfyUI Python set, so a node can reuse the
+# server's exact torch/CUDA stack instead of pinning a second one from a
+# separate `python3Packages` instance.
+lib.extendMkDerivation {
+  constructDrv = stdenvNoCC.mkDerivation;
+
+  excludeDrvArgNames = [
+    "installName"
+    "pythonDeps"
+  ];
+
+  extendDrvArgs =
+    finalAttrs:
+    {
+      pname,
+      version,
+      src,
+      installName ? finalAttrs.pname,
+      pythonDeps ? (_: [ ]),
+      ...
+    }@args:
+    {
+      inherit pname version src;
+
+      dontBuild = args.dontBuild or true;
+      dontConfigure = args.dontConfigure or true;
+
+      installPhase =
+        args.installPhase or ''
+          runHook preInstall
+
+          mkdir -p $out
+          cp -r . $out/
+
+          # Every directory-style ComfyUI node has an __init__.py at its root.
+          test -f $out/__init__.py
+
+          runHook postInstall
+        '';
+
+      passthru = (args.passthru or { }) // {
+        comfyui = {
+          isCustomNode = true;
+          inherit installName pythonDeps;
+        };
+      };
+    };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aff1acb42ebf..20935fc16b06 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2121,6 +2121,8 @@ with pkgs;
 
   nanoemoji = with python3Packages; toPythonApplication nanoemoji;
 
+  buildComfyUICustomNode = callPackage ../by-name/co/comfyui/build-custom-node.nix { };
+
   buildNavidromeGoPlugin = callPackage ../by-name/na/navidrome/plugins/build-go-plugin.nix { };
 
   buildNavidromeRustPlugin = callPackage ../by-name/na/navidrome/plugins/build-rust-plugin.nix { };
