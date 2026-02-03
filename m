From: "HHR2020" <76608828+HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linyaps: 1.11.1 -> 1.11.2
Date: Tue, 03 Feb 2026 05:55:41 +0000
Message-ID: <486478.patch.0257d32670bd@nixpkgs.nixlore.dev>
In-Reply-To: <486478@nixpkgs.nixlore.dev>
References: <486478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486478/commits/0257d32670bdc1faa0af93fd3358398bda110310
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added versionCheckHook, because upstream didn't update the version in
previous releases.

(cherry picked from commit 06fdae93e2ef054680cff68baa14c0d4c4496548)
---
 pkgs/by-name/li/linyaps/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/linyaps/package.nix b/pkgs/by-name/li/linyaps/package.nix
index 71f92f72c029..c2fc8e32ff08 100644
--- a/pkgs/by-name/li/linyaps/package.nix
+++ b/pkgs/by-name/li/linyaps/package.nix
@@ -24,6 +24,7 @@
   uncrustify,
   xz,
   yaml-cpp,
+  versionCheckHook,
   bash,
   binutils,
   coreutils,
@@ -38,13 +39,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "linyaps";
-  version = "1.11.1";
+  version = "1.11.2";
 
   src = fetchFromGitHub {
     owner = "OpenAtom-Linyaps";
     repo = finalAttrs.pname;
     tag = finalAttrs.version;
-    hash = "sha256-iGdZc+i1l/+raI7Pjpj3LOtxvSJ37fUth3VsKaV54u0=";
+    hash = "sha256-FpmsrH4Xphf4QKtAJEaoVdE9S7hWlCayDbEnYZ9o4iI=";
   };
 
   patches = [
@@ -99,6 +100,9 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.cmakeBool "CPM_LOCAL_PACKAGES_ONLY" true)
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   postInstall = ''
     # move to the right location for systemd.packages option
     # https://github.com/NixOS/nixpkgs/blob/85dbfc7aaf52ecb755f87e577ddbe6dbbdbc1054/nixos/modules/system/boot/systemd.nix#L605
