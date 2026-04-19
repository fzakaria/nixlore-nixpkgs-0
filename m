From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/yazi: add dependency support to plugins
Date: Sun, 19 Apr 2026 09:38:25 +0000
Message-ID: <511332.patch.4c6cb8c6fd96@nixpkgs.nixlore.dev>
In-Reply-To: <511332@nixpkgs.nixlore.dev>
References: <511332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511332/commits/4c6cb8c6fd96a228e5a9597fce77bc0368954a9a
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yazi/package.nix              | 4 +++-
 pkgs/by-name/ya/yazi/plugins/default.nix      | 3 +++
 pkgs/by-name/ya/yazi/plugins/yafg/default.nix | 8 ++++++++
 3 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yazi/package.nix b/pkgs/by-name/ya/yazi/package.nix
index 917605f0bfc6..ce787ba9f5ac 100644
--- a/pkgs/by-name/ya/yazi/package.nix
+++ b/pkgs/by-name/ya/yazi/package.nix
@@ -43,7 +43,9 @@
 }:
 
 let
-  runtimePaths = [ file ] ++ optionalDeps ++ extraPackages;
+  pluginDeps = lib.concatMap (plugin: plugin.dependencies or [ ]) (lib.attrValues plugins);
+
+  runtimePaths = [ file ] ++ pluginDeps ++ optionalDeps ++ extraPackages;
 
   settingsFormat = formats.toml { };
 
diff --git a/pkgs/by-name/ya/yazi/plugins/default.nix b/pkgs/by-name/ya/yazi/plugins/default.nix
index 95a96de7c653..20945ae6ead9 100644
--- a/pkgs/by-name/ya/yazi/plugins/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/default.nix
@@ -14,6 +14,7 @@ let
       src,
       meta ? { },
       installPhase ? null,
+      dependencies ? [ ],
       ...
     }:
     let
@@ -23,6 +24,8 @@ let
     stdenvNoCC.mkDerivation (
       args
       // {
+        propagatedBuildInputs = args.propagatedBuildInputs or [ ] ++ dependencies;
+
         installPhase =
           if installPhase != null then
             installPhase
diff --git a/pkgs/by-name/ya/yazi/plugins/yafg/default.nix b/pkgs/by-name/ya/yazi/plugins/yafg/default.nix
index 9caad715c4a2..7251471f06fa 100644
--- a/pkgs/by-name/ya/yazi/plugins/yafg/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/yafg/default.nix
@@ -2,6 +2,9 @@
   lib,
   fetchFromGitHub,
   mkYaziPlugin,
+
+  ripgrep,
+  fzf,
 }:
 mkYaziPlugin {
   pname = "yafg.yazi";
@@ -14,6 +17,11 @@ mkYaziPlugin {
     hash = "sha256-xTZ+6KRr85A4QpPWAE9QN1AnUVnCw/tvRvsWOmmayao=";
   };
 
+  dependencies = [
+    ripgrep
+    fzf
+  ];
+
   meta = {
     description = "Fuzzy find and grep plugin for Yazi file manager with interactive ripgrep and fzf search";
     homepage = "https://github.com/XYenon/yafg.yazi";
