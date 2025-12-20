From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] darktable: fix build on Darwin
Date: Sat, 20 Dec 2025 14:50:15 +0000
Message-ID: <472722.patch.a3bed3f49373@nixpkgs.nixlore.dev>
In-Reply-To: <472722@nixpkgs.nixlore.dev>
References: <472722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472722/commits/a3bed3f4937397527b5af2b4955b27899f66f588
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was failing versionCheckHook: see https://hydra.nixos.org/build/315957901/nixlog/1/tail.
---
 pkgs/by-name/da/darktable/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index ebd9a93d58c1..a03f25225296 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -76,6 +76,7 @@
   gtk-mac-integration,
 
   versionCheckHook,
+  writableTmpDirAsHomeHook,
   gitUpdater,
 }:
 
@@ -96,8 +97,8 @@ stdenv.mkDerivation rec {
     ninja
     perl
     pkg-config
-    wrapGAppsHook3
     saxon # Use Saxon instead of libxslt to fix XSLT generate-id() consistency issues
+    wrapGAppsHook3
   ];
 
   buildInputs = [
@@ -197,7 +198,10 @@ stdenv.mkDerivation rec {
 
   nativeInstallCheckInputs = [
     versionCheckHook
+    writableTmpDirAsHomeHook
   ];
+  versionCheckKeepEnvironment = [ "HOME" ];
+  versionCheckProgram = "${placeholder "out"}/bin/darktable-cli";
   versionCheckProgramArg = "--version";
   doInstallCheck = true;
 
