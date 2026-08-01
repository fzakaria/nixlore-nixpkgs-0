From: "Biswapriyo Nath" <nathbappai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] android-tools: 36.0.1 -> 37.0.0
Date: Sat, 01 Aug 2026 09:46:05 +0000
Message-ID: <548024.patch.a084cb6191d8@nixpkgs.nixlore.dev>
In-Reply-To: <548024@nixpkgs.nixlore.dev>
References: <548024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548024/commits/a084cb6191d82e2dd8d2160c04fbc33df7c05cdf
X-GitHub-Login: Biswa96
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove golang dependency which was removed in upstream.
It was used for testing in boringssl.
---
 pkgs/tools/misc/android-tools/default.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/tools/misc/android-tools/default.nix b/pkgs/tools/misc/android-tools/default.nix
index f5678be64de7..79de08b8d917 100644
--- a/pkgs/tools/misc/android-tools/default.nix
+++ b/pkgs/tools/misc/android-tools/default.nix
@@ -6,7 +6,6 @@
   ninja,
   pkg-config,
   perl,
-  go,
   python3,
   protobuf,
   zlib,
@@ -25,11 +24,11 @@ in
 
 stdenv.mkDerivation rec {
   pname = "android-tools";
-  version = "36.0.1";
+  version = "37.0.0";
 
   src = fetchurl {
     url = "https://github.com/nmeum/android-tools/releases/download/${version}/android-tools-${version}.tar.xz";
-    hash = "sha256-OOioS3OUgBQd4INr9tWBszOax9U9D3zowESjNoyML48=";
+    hash = "sha256-JyXQn4kqOjjlNEKfR6Mh9Y7PajFpyqQskV+yy31Gvg4=";
   };
 
   nativeBuildInputs = [
@@ -37,7 +36,6 @@ stdenv.mkDerivation rec {
     ninja
     pkg-config
     perl
-    go
   ];
   buildInputs = [
     protobuf
@@ -52,10 +50,6 @@ stdenv.mkDerivation rec {
   ];
   propagatedBuildInputs = [ pythonEnv ];
 
-  preConfigure = ''
-    export GOCACHE=$TMPDIR/go-cache
-  '';
-
   meta = {
     description = "Android SDK platform tools";
     longDescription = ''
