From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] x265: avoid use of cmakeFlagsArray
Date: Thu, 26 Nov 2026 21:20:39 +0000
Message-ID: <593853.patch.45edce7d52ee@nixpkgs.nixlore.dev>
In-Reply-To: <593853@nixpkgs.nixlore.dev>
References: <593853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593853/commits/45edce7d52ee7ea68c71d899c51dd6a460d11d9c
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since __structuredAttrs are enabled we can and should always use cmakeFlags directly.
---
 pkgs/by-name/x2/x265/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/x2/x265/package.nix b/pkgs/by-name/x2/x265/package.nix
index 16060ae7d436..1f63a25afb86 100644
--- a/pkgs/by-name/x2/x265/package.nix
+++ b/pkgs/by-name/x2/x265/package.nix
@@ -139,9 +139,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   preConfigure =
     lib.optionalString multibitdepthSupport ''
-      cmake -B build-10bits "''${cmakeFlags[@]}" "''${cmakeFlagsArray[@]}" "''${cmakeStaticLibFlags[@]}"
-      cmake -B build-12bits "''${cmakeFlags[@]}" "''${cmakeFlagsArray[@]}" "''${cmakeStaticLibFlags[@]}" ${lib.cmakeBool "MAIN12" true}
-      cmakeFlagsArray+=(
+      cmake -B build-10bits "''${cmakeFlags[@]}" "''${cmakeStaticLibFlags[@]}"
+      cmake -B build-12bits "''${cmakeFlags[@]}" "''${cmakeStaticLibFlags[@]}" ${lib.cmakeBool "MAIN12" true}
+      cmakeFlags+=(
         ${lib.cmakeFeature "EXTRA_LIB" "\"x265-10.a;x265-12.a\""}
         ${lib.cmakeFeature "EXTRA_LINK_FLAGS" "-L."}
         ${lib.cmakeBool "LINKED_10BIT" true}
@@ -149,7 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
       )
     ''
     + ''
-      cmakeFlagsArray+=(
+      cmakeFlags+=(
         ${lib.cmakeBool "GIT_ARCHETYPE" true} # https://bugs.gentoo.org/814116
         ${lib.cmakeBool "ENABLE_SHARED" (!stdenv.hostPlatform.isStatic)}
         ${lib.cmakeBool "HIGH_BIT_DEPTH" false}
