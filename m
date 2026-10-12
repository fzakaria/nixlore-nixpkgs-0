From: "Filip Myslinski" <filipmyslinski2006@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cloudfoundry-cli: add withPlugins
Date: Mon, 12 Oct 2026 14:21:27 +0000
Message-ID: <573214.patch.a0b518a0d6de@nixpkgs.nixlore.dev>
In-Reply-To: <573214@nixpkgs.nixlore.dev>
References: <573214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573214/commits/a0b518a0d6de5e369b52d2f7c1fabe49d71a30be
X-GitHub-Login: Vo1dSh4d0w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloudfoundry-cli/package.nix  | 24 +++++++++
 .../cl/cloudfoundry-cli/with-plugins.nix      | 49 +++++++++++++++++++
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/cl/cloudfoundry-cli/with-plugins.nix

diff --git a/pkgs/by-name/cl/cloudfoundry-cli/package.nix b/pkgs/by-name/cl/cloudfoundry-cli/package.nix
index 50302972887e..510873ebfe43 100644
--- a/pkgs/by-name/cl/cloudfoundry-cli/package.nix
+++ b/pkgs/by-name/cl/cloudfoundry-cli/package.nix
@@ -1,9 +1,11 @@
 {
   lib,
+  callPackage,
   buildGoModule,
   fetchFromGitHub,
   fetchurl,
   installShellFiles,
+  runCommand,
   versionCheckHook,
   writableTmpDirAsHomeHook,
 }:
@@ -53,6 +55,28 @@ buildGoModule (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
+  passthru = {
+    withPlugins = callPackage ./with-plugins.nix {
+      cloudfoundry-cli = finalAttrs.finalPackage;
+    };
+
+    tests.with-plugins =
+      runCommand "cloudfoundry-cli-with-plugins-test"
+        {
+          nativeBuildInputs = [
+            (finalAttrs.finalPackage.withPlugins (ps: [ ps.multiapps ]))
+            writableTmpDirAsHomeHook
+          ];
+        }
+        ''
+          cf plugins | tee plugins.txt
+          grep -q '^multiapps' plugins.txt
+          cf deploy --help > deploy-help.txt
+          grep -q 'Deploy a multi-target app archive' deploy-help.txt
+          touch $out
+        '';
+  };
+
   meta = {
     description = "Official command line client for Cloud Foundry";
     homepage = "https://github.com/cloudfoundry/cli";
diff --git a/pkgs/by-name/cl/cloudfoundry-cli/with-plugins.nix b/pkgs/by-name/cl/cloudfoundry-cli/with-plugins.nix
new file mode 100644
index 000000000000..c78fe10062f8
--- /dev/null
+++ b/pkgs/by-name/cl/cloudfoundry-cli/with-plugins.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  runCommand,
+  symlinkJoin,
+  makeBinaryWrapper,
+  writableTmpDirAsHomeHook,
+  cloudfoundry-cli,
+  cloudfoundryCliPlugins,
+}:
+
+pluginsFun:
+
+let
+  plugins = pluginsFun cloudfoundryCliPlugins;
+
+  # cf reads installed plugins from $CF_PLUGIN_HOME/.cf/plugins/config.json,
+  # which holds metadata queried from each plugin binary at install time,
+  # so let cf itself populate the plugin home.
+  pluginHome =
+    runCommand "cloudfoundry-cli-plugin-home"
+      {
+        nativeBuildInputs = [
+          cloudfoundry-cli
+          writableTmpDirAsHomeHook
+        ];
+        # cf talks to the plugin over loopback RPC to read its metadata
+        __darwinAllowLocalNetworking = true;
+      }
+      ''
+        mkdir -p $out
+        export CF_PLUGIN_HOME=$out
+        ${lib.concatMapStringsSep "\n" (p: "cf install-plugin -f ${lib.getExe p}") plugins}
+      '';
+in
+symlinkJoin {
+  pname = "cloudfoundry-cli-with-plugins";
+  inherit (cloudfoundry-cli) version;
+  paths = [ cloudfoundry-cli ];
+  nativeBuildInputs = [ makeBinaryWrapper ];
+  postBuild = ''
+    rm $out/bin/cf
+    makeWrapper ${lib.getExe cloudfoundry-cli} $out/bin/cf \
+      --set-default CF_PLUGIN_HOME ${pluginHome}
+  '';
+  passthru = {
+    inherit pluginHome plugins;
+  };
+  inherit (cloudfoundry-cli) meta;
+}
