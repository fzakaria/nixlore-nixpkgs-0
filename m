From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] flann: fix build with cmake4
Date: Wed, 05 Nov 2025 08:02:31 +0000
Message-ID: <458755.patch.edcd6ac60553@nixpkgs.nixlore.dev>
In-Reply-To: <458755@nixpkgs.nixlore.dev>
References: <458755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458755/commits/edcd6ac60553a4133647d7b9f1653d882f2edf0d
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ihar Hrachyshka <ihar.hrachyshka@gmail.com>
---
 pkgs/by-name/fl/flann/package.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flann/package.nix b/pkgs/by-name/fl/flann/package.nix
index 40d4f54fc45b..ca8c475242c4 100644
--- a/pkgs/by-name/fl/flann/package.nix
+++ b/pkgs/by-name/fl/flann/package.nix
@@ -33,6 +33,14 @@ stdenv.mkDerivation rec {
       url = "https://salsa.debian.org/science-team/flann/-/raw/debian/1.9.1+dfsg-9/debian/patches/0001-src-cpp-fix-cmake-3.11-build.patch";
       sha256 = "REsBnbe6vlrZ+iCcw43kR5wy2o6q10RM73xjW5kBsr4=";
     })
+    # Fix cmake4 build: https://github.com/flann-lib/flann/pull/480
+    (fetchpatch {
+      name = "fix-cmake4-build.patch";
+      url = "https://github.com/flann-lib/flann/commit/25eb56ec78472bd419a121c6905095a793cf8992.patch";
+      sha256 = "sha256-wj1z3Z1eTvvKEeWiqPHbNZkF1hsruh4AZ22ALbRWi8M=";
+      includes = [ "CMakeLists.txt" ];
+      hunks = [ "1" ];
+    })
   ]
   ++ lib.optionals (!stdenv.cc.isClang) [
     # Avoid the bundled version of LZ4 and instead use the system one.
@@ -42,8 +50,10 @@ stdenv.mkDerivation rec {
     })
     # Fix LZ4 string separator issue, see: https://github.com/flann-lib/flann/pull/480
     (fetchpatch {
+      name = "fix-lz4-string-separator.patch";
       url = "https://github.com/flann-lib/flann/commit/25eb56ec78472bd419a121c6905095a793cf8992.patch";
-      sha256 = "qt8h576Gn8uR7+T9u9bEBIRz6e6AoTKpa1JfdZVvW9s=";
+      sha256 = "sha256-iIztL1LtAO427SD12q2TV2HgMiFysQ4di2AEpUoMKfY=";
+      hunks = [ "2-" ];
     })
   ]
   ++ lib.optionals stdenv.cc.isClang [
