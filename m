From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pbrt: 2018-08-15 -> 2023-09-03
Date: Fri, 31 Oct 2025 03:53:08 +0000
Message-ID: <457145.patch.85bf97fbaec0@nixpkgs.nixlore.dev>
In-Reply-To: <457145@nixpkgs.nixlore.dev>
References: <457145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457145/commits/85bf97fbaec0b580622016d903122b440fb98b3c
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pb/pbrt/package.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/pb/pbrt/package.nix b/pkgs/by-name/pb/pbrt/package.nix
index cb9b8d6f0519..5004e17e56b1 100644
--- a/pkgs/by-name/pb/pbrt/package.nix
+++ b/pkgs/by-name/pb/pbrt/package.nix
@@ -9,20 +9,19 @@
 }:
 
 stdenv.mkDerivation {
-  version = "2018-08-15";
+  version = "2023-09-03";
   pname = "pbrt-v3";
 
   src = fetchFromGitHub {
-    rev = "86b5821308088deea70b207bc8c22219d0103d65";
+    rev = "13d871faae88233b327d04cda24022b8bb0093ee";
     owner = "mmp";
     repo = "pbrt-v3";
-    sha256 = "0f7ivsczba6zfk5f0bba1js6dcwf6w6jrkiby147qp1sx5k35cv8";
+    hash = "sha256-xg99l1o4MychQiOYkfsvD9vO0ysfmgQyaNaf8oqoWzk=";
     fetchSubmodules = true;
   };
 
-  patches = [
-    # https://github.com/mmp/pbrt-v3/issues/196
-    ./openexr-cmake-3.12.patch
+  cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
   ];
 
   nativeBuildInputs = [
@@ -32,12 +31,12 @@ stdenv.mkDerivation {
   ];
   buildInputs = [ zlib ];
 
-  meta = with lib; {
+  meta = {
     homepage = "https://pbrt.org/";
     description = "Renderer described in the third edition of the book 'Physically Based Rendering: From Theory To Implementation'";
-    platforms = platforms.linux;
-    license = licenses.bsd2;
-    maintainers = [ maintainers.juliendehos ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.juliendehos ];
     priority = 10;
   };
 }
