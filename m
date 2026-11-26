From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] x264: add pkgConfigModules/testMetaPkgConfig
Date: Thu, 26 Nov 2026 21:28:17 +0000
Message-ID: <593858.patch.1cf74b59fd6c@nixpkgs.nixlore.dev>
In-Reply-To: <593858@nixpkgs.nixlore.dev>
References: <593858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593858/commits/1cf74b59fd6c115bc782b65c40a9717bd4facff2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x2/x264/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/x2/x264/package.nix b/pkgs/by-name/x2/x264/package.nix
index fd674e232841..1fd528eefd16 100644
--- a/pkgs/by-name/x2/x264/package.nix
+++ b/pkgs/by-name/x2/x264/package.nix
@@ -3,10 +3,11 @@
   lib,
   fetchFromGitLab,
   nasm,
+  testers,
   enableShared ? !stdenv.hostPlatform.isStatic,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "x264";
   version = "0-unstable-2025-09-10";
 
@@ -60,6 +61,8 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = lib.optional stdenv.hostPlatform.isx86 nasm;
 
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
   strictDeps = true;
   __structuredAttrs = true;
 
@@ -70,5 +73,6 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix ++ lib.platforms.windows;
     maintainers = [ ];
+    pkgConfigModules = [ "x264" ];
   };
-}
+})
