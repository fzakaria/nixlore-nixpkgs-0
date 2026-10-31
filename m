From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amethyst-mod-manager{,-unfree}: init at 2.6.1; python3Packages.libloot: init at 0.29.6
Date: Sat, 31 Oct 2026 16:14:01 +0000
Message-ID: <547296.r5723720004@nixpkgs.nixlore.dev>
In-Reply-To: <547296@nixpkgs.nixlore.dev>
References: <547296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547296#pullrequestreview-5723720004
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Diff of some changes I think need to happen.

- Add missing pyyaml
- Force using nix Python
- Move to postFixup for cleanup. [Copying coolercontrol here](https://github.com/NixOS/nixpkgs/blob/1c89083e451e891152365b799595cf7790a43325/pkgs/applications/system/coolercontrol/coolercontrold.nix#L78).
- Add ffmpeg-headless for wabbajack. [See here](https://github.com/ChrisDKN/Amethyst-Mod-Manager/blob/c25cffff2585a5615433c5dc96d0be47d9a68bb9/src/Utils/wabbajack/bsa_setup.py#L146)
- `fuse-overlayfs` and `util-linux` for non-nixos
- Modernize: finalAttrs and moving the let in to passthru

Probably some stuff to take upstream too. It also would be nice to have a `--version` flag so we can add a `doInstallCheck`

``` patch
diff --git a/pkgs/by-name/am/amethyst-mod-manager/package.nix b/pkgs/by-name/am/amethyst-mod-manager/package.nix
index 4b2898afdc3f..842d4d954182 100644
--- a/pkgs/by-name/am/amethyst-mod-manager/package.nix
+++ b/pkgs/by-name/am/amethyst-mod-manager/package.nix
@@ -7,6 +7,8 @@
   curl,
   enableUnfree ? false,
   fetchFromGitHub,
+  ffmpeg-headless,
+  fuse-overlayfs,
   glib,
   lib,
   libarchive,
@@ -18,32 +20,24 @@
   qt6,
   rustPlatform,
   umu-launcher,
+  util-linux,
   vgmstream,
   winetricks,
   xdg-utils,
 }:
-let
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "amethyst-mod-manager";
   version = "2.6.0";
+  pyproject = false;
+
   src = fetchFromGitHub {
     owner = "ChrisDKN";
     repo = "Amethyst-Mod-Manager";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-HMXyP3zTt94YUh4gsW/vcJkEmO5RIUKrO7COuM9TzpE=";
   };

-  amethyst-filegraph = rustPlatform.buildRustPackage {
-    inherit src;
-    pname = "amethyst-filegraph";
-    version = "0.1.0";
-    sourceRoot = "${src.name}/native/amethyst_filegraph";
-    cargoHash = "sha256-PGyUuwwU44/0lHfHEipgi5TxGyXbdDPar/mDqHLFsgM=";
-  };
-in
-python3Packages.buildPythonApplication {
-  inherit src version;
-  pname = "amethyst-mod-manager";
-  pyproject = false;
-
   nativeBuildInputs = [
     meson
     ninja
@@ -61,6 +55,7 @@ python3Packages.buildPythonApplication {
     lz4
     zstandard
     requests
+    pyyaml
     keyring
     jeepney
     msgpack
@@ -78,8 +73,11 @@ python3Packages.buildPythonApplication {
   postPatch = ''
     patchShebangs src/version.py

+    substituteInPlace amethyst-mod-manager amethyst-mod-manager-cli \
+        --replace-fail "exec python3" "exec ${python3Packages.python.interpreter}"
+
     # amethyst_filegraph
-    install ${amethyst-filegraph}/lib/libamethyst_filegraph.so src/amethyst_filegraph.abi3.so
+    install ${finalAttrs.passthru.amethyst-filegraph}/lib/libamethyst_filegraph.so src/amethyst_filegraph.abi3.so

     # get_tools_dir
     substituteInPlace src/Utils/wine/protontricks.py \
@@ -95,20 +93,22 @@ python3Packages.buildPythonApplication {

   dontWrapQtApps = true;

-  preFixup = ''
+  postFixup = ''
     makeWrapperArgs+=(
-        --set PYTHONPATH "$out/${python3Packages.python.sitePackages}:$PYTHONPATH"
+        --prefix PYTHONPATH : "$program_PYTHONPATH"
         --suffix PATH : "${
           lib.makeBinPath [
             (if enableUnfree then _7zz-rar else _7zz)
             bash
             bubblewrap # bwrap
             curl
+            ffmpeg-headless
+            fuse-overlayfs # non-nixos
             glib # gio, gdbus
             libarchive # bsdtar
             me3
-            python3Packages.python
             umu-launcher # umu-run
+            util-linux # flock, ionice, mountpoint
             vgmstream # vgmstream-cli
             xdg-utils # xdg-open, xdg-mime, xdg-settings
           ]
@@ -130,7 +130,13 @@ python3Packages.buildPythonApplication {
   __structuredAttrs = true;

   passthru = {
-    inherit amethyst-filegraph;
+    amethyst-filegraph = rustPlatform.buildRustPackage {
+      inherit (finalAttrs) src;
+      pname = "amethyst-filegraph";
+      version = "0.1.0";
+      sourceRoot = "${finalAttrs.src.name}/native/amethyst_filegraph";
+      cargoHash = "sha256-PGyUuwwU44/0lHfHEipgi5TxGyXbdDPar/mDqHLFsgM=";
+    };
     updateScript = nix-update-script {
       extraArgs = [
         "--subpackage"
@@ -142,10 +148,10 @@ python3Packages.buildPythonApplication {
   meta = {
     description = "Linux native mod manager for a variety of games";
     homepage = "https://github.com/ChrisDKN/Amethyst-Mod-Manager";
-    changelog = "https://github.com/ChrisDKN/Amethyst-Mod-Manager/blob/${src.tag}/Changelog.txt";
+    changelog = "https://github.com/ChrisDKN/Amethyst-Mod-Manager/blob/${finalAttrs.src.tag}/Changelog.txt";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ RoGreat ];
     mainProgram = "amethyst-mod-manager";
     platforms = lib.platforms.linux;
   };
-}
+})
```
