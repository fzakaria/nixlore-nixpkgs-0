From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/63] dpkg: enable strictDeps
Date: Wed, 02 Sep 2026 13:15:59 +0000
Message-ID: <559141.patch.05be4476d9e4@nixpkgs.nixlore.dev>
In-Reply-To: <559141@nixpkgs.nixlore.dev>
References: <559141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559141/commits/05be4476d9e4120d55df27cc7f90e6507dcd4b8b
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dpkg/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/dp/dpkg/package.nix b/pkgs/by-name/dp/dpkg/package.nix
index e6aecac386cd..c838c4294c20 100644
--- a/pkgs/by-name/dp/dpkg/package.nix
+++ b/pkgs/by-name/dp/dpkg/package.nix
@@ -16,6 +16,7 @@
   diffutils,
   versionCheckHook,
   glibc,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -113,7 +114,9 @@ stdenv.mkDerivation (finalAttrs: {
     xz
     zstd
     libmd
+    bashNonInteractive
   ];
+
   nativeBuildInputs = [
     makeWrapper
     perl
@@ -121,6 +124,8 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
+  strictDeps = true;
+
   postInstall = ''
     for i in $out/bin/*; do
       if head -n 1 $i | grep -q perl; then
