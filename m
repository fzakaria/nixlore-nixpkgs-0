From: "mourogurt" <maxis1191@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] qtcreator: added function to compose package with plug-ins
Date: Fri, 29 Aug 2025 17:07:56 +0000
Message-ID: <438322.patch.08057f1c6db1@nixpkgs.nixlore.dev>
In-Reply-To: <438322@nixpkgs.nixlore.dev>
References: <438322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438322/commits/08057f1c6db1890f02d2d4152a95e159bf6b60bf
X-GitHub-Login: mourogurt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/qtcreator/default.nix  |  5 ++++
 .../tools/qtcreator/with-plugins.nix          | 23 +++++++++++++++++++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/tools/qtcreator/with-plugins.nix

diff --git a/pkgs/development/tools/qtcreator/default.nix b/pkgs/development/tools/qtcreator/default.nix
index 603c69a4fc9f..cabba61c97cc 100644
--- a/pkgs/development/tools/qtcreator/default.nix
+++ b/pkgs/development/tools/qtcreator/default.nix
@@ -27,6 +27,7 @@
   rustc-demangle,
   elfutils,
   perf,
+  callPackage,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -104,6 +105,10 @@ stdenv.mkDerivation (finalAttrs: {
     substituteInPlace ''${!outputDev}/lib/cmake/QtCreator/QtCreatorConfig.cmake --replace "$out/" ""
   '';
 
+  passthru = {
+    withPackages = callPackage ./with-plugins.nix { };
+  };
+
   meta = {
     description = "Cross-platform IDE tailored to the needs of Qt developers";
     longDescription = ''
diff --git a/pkgs/development/tools/qtcreator/with-plugins.nix b/pkgs/development/tools/qtcreator/with-plugins.nix
new file mode 100644
index 000000000000..6aa7b5f7d76b
--- /dev/null
+++ b/pkgs/development/tools/qtcreator/with-plugins.nix
@@ -0,0 +1,23 @@
+{
+  pkgs,
+  lib,
+  qtcreator,
+  ...
+}:
+f:
+let
+  plugins_arg = builtins.foldl' (
+    acc: val: acc + "-pluginpath ${val.outPath}/lib/qtcreator/plugins/"
+  ) "" f;
+  qtcreator_runner = pkgs.writeShellScriptBin "qtcreator" ''
+    exec ${lib.getExe qtcreator} ${plugins_arg} "$@"
+  '';
+in
+pkgs.symlinkJoin {
+  inherit (qtcreator) version meta;
+  name = "qtcreator-with-plugins";
+  paths = [
+    qtcreator_runner
+    qtcreator
+  ];
+}
