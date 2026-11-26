From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] snappy: use tag, cmakeBool, --replace-fail
Date: Thu, 26 Nov 2026 14:41:56 +0000
Message-ID: <593666.patch.91f512cbb077@nixpkgs.nixlore.dev>
In-Reply-To: <593666@nixpkgs.nixlore.dev>
References: <593666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593666/commits/91f512cbb07770d076a22808348a9ad58cb2612e
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snappy/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sn/snappy/package.nix b/pkgs/by-name/sn/snappy/package.nix
index 41f4dc470619..bb49260e7acf 100644
--- a/pkgs/by-name/sn/snappy/package.nix
+++ b/pkgs/by-name/sn/snappy/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "google";
     repo = "snappy";
-    rev = finalAttrs.version;
+    tag = finalAttrs.version;
     hash = "sha256-bMZD8EI9dvDGupfos4hi/0ShBkrJlI5Np9FxE6FfrNE=";
   };
 
@@ -48,14 +48,14 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   cmakeFlags = [
-    "-DBUILD_SHARED_LIBS=${if static then "OFF" else "ON"}"
-    "-DSNAPPY_BUILD_TESTS=OFF"
-    "-DSNAPPY_BUILD_BENCHMARKS=OFF"
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!static))
+    (lib.cmakeBool "SNAPPY_BUILD_TESTS" false)
+    (lib.cmakeBool "SNAPPY_BUILD_BENCHMARKS" false)
   ];
 
   postInstall = ''
     substituteInPlace "$out"/lib/cmake/Snappy/SnappyTargets.cmake \
-      --replace 'INTERFACE_INCLUDE_DIRECTORIES "''${_IMPORT_PREFIX}/include"' 'INTERFACE_INCLUDE_DIRECTORIES "'$dev'"'
+      --replace-fail 'INTERFACE_INCLUDE_DIRECTORIES "''${_IMPORT_PREFIX}/include"' 'INTERFACE_INCLUDE_DIRECTORIES "'$dev'"'
 
     mkdir -p $dev/lib/pkgconfig
     cat <<EOF > $dev/lib/pkgconfig/snappy.pc
