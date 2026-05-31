From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ladybird: fix wrong icu error
Date: Sun, 31 May 2026 14:41:46 +0000
Message-ID: <526377.patch.7aae69f48e97@nixpkgs.nixlore.dev>
In-Reply-To: <526377@nixpkgs.nixlore.dev>
References: <526377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526377/commits/7aae69f48e976584e935aae798a017cb453a57c3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5db64038cbb3872ec078b061c5580db9abcee37d)
---
 pkgs/by-name/la/ladybird/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/la/ladybird/package.nix b/pkgs/by-name/la/ladybird/package.nix
index f31731a18c96..47d584108578 100644
--- a/pkgs/by-name/la/ladybird/package.nix
+++ b/pkgs/by-name/la/ladybird/package.nix
@@ -19,6 +19,7 @@
   libxcrypt,
   mimalloc,
   openssl,
+  perl,
   python3,
   qt6Packages,
   woff2,
@@ -58,6 +59,10 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     sed -i '/iconutil/d' UI/CMakeLists.txt
 
+    perl -0pi -e \
+      's/find_package\(ICU 78\.[0-9]+ EXACT REQUIRED COMPONENTS data i18n uc\)/find_package(ICU ${icu78.version} EXACT REQUIRED COMPONENTS data i18n uc)/ or die "ICU dependency not found\n"' \
+      Meta/CMake/check_for_dependencies.cmake
+
     # Don't set absolute paths in RPATH
     substituteInPlace Meta/CMake/lagom_install_options.cmake \
       --replace-fail "\''${CMAKE_INSTALL_BINDIR}" "bin" \
@@ -86,6 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     cargo
     cmake
     ninja
+    perl
     pkg-config
     python3
     rustPlatform.cargoSetupHook
