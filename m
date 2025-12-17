From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] x265: fix build with structuredAttrs
Date: Wed, 17 Dec 2025 01:02:24 +0000
Message-ID: <471512.patch.91cf291d3260@nixpkgs.nixlore.dev>
In-Reply-To: <471512@nixpkgs.nixlore.dev>
References: <471512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471512/commits/91cf291d3260cc1a7a4a9131e250cf1f6c8a0451
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/x2/x265/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/x2/x265/package.nix b/pkgs/by-name/x2/x265/package.nix
index c3610a634857..c18c1a72d1f1 100644
--- a/pkgs/by-name/x2/x265/package.nix
+++ b/pkgs/by-name/x2/x265/package.nix
@@ -151,8 +151,8 @@ stdenv.mkDerivation rec {
 
   preConfigure =
     lib.optionalString multibitdepthSupport ''
-      cmake -B build-10bits $cmakeFlags "''${cmakeFlagsArray[@]}" $cmakeStaticLibFlags
-      cmake -B build-12bits $cmakeFlags "''${cmakeFlagsArray[@]}" $cmakeStaticLibFlags -DMAIN12=ON
+      cmake -B build-10bits "''${cmakeFlags[@]}" "''${cmakeFlagsArray[@]}" "''${cmakeStaticLibFlags[@]}"
+      cmake -B build-12bits "''${cmakeFlags[@]}" "''${cmakeFlagsArray[@]}" "''${cmakeStaticLibFlags[@]}" -DMAIN12=ON
       cmakeFlagsArray+=(
         -DEXTRA_LIB="x265-10.a;x265-12.a"
         -DEXTRA_LINK_FLAGS=-L.
@@ -198,6 +198,8 @@ stdenv.mkDerivation rec {
     ln -s $out/bin/*.dll $out/lib
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Library for encoding H.265/HEVC video streams";
     mainProgram = "x265";
