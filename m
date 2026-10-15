From: "Biswapriyo Nath" <nathbappai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-tools: 37.0.0 -> 37.0.0p1
Date: Thu, 15 Oct 2026 14:20:19 +0000
Message-ID: <574477.patch.1467a97965e7@nixpkgs.nixlore.dev>
In-Reply-To: <574477@nixpkgs.nixlore.dev>
References: <574477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574477/commits/1467a97965e756826b0b2bcec21d681e13600578
X-GitHub-Login: Biswa96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts 902b9eb4b2d9d59d360d26fe5c791d28182ee243 to use latest protobuf.
---
 pkgs/tools/misc/android-tools/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
index a3048bb55a1c..62c7f4f91704 100644
--- a/pkgs/tools/misc/android-tools/default.nix
+++ b/pkgs/tools/misc/android-tools/default.nix
@@ -7,9 +7,7 @@
   pkg-config,
   perl,
   python3,
-  # fails to build with protobuf_36
-  # FIXME: unpin when upstream is fixed
-  protobuf_35,
+  protobuf,
   zlib,
   gtest,
   brotli,
@@ -26,11 +24,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "android-tools";
-  version = "37.0.0";
+  version = "37.0.0p1";
 
   src = fetchurl {
     url = "https://github.com/nmeum/android-tools/releases/download/${version}/android-tools-${version}.tar.xz";
-    hash = "sha256-JyXQn4kqOjjlNEKfR6Mh9Y7PajFpyqQskV+yy31Gvg4=";
+    hash = "sha256-LG3hq+FrIRx9n1knYhfhT9ng4Ysg4zHTyENY9d/9V24=";
   };
 
   nativeBuildInputs = [
@@ -40,7 +38,7 @@ stdenv.mkDerivation rec {
     perl
   ];
   buildInputs = [
-    protobuf_35
+    protobuf
     zlib
     gtest
     brotli
