From: "Kornelijus Survila" <kornholijo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] foundationdb: 7.3.42 -> 7.3.68
Date: Wed, 24 Dec 2025 05:56:32 +0000
Message-ID: <473778.patch.45f2afd30ff1@nixpkgs.nixlore.dev>
In-Reply-To: <473778@nixpkgs.nixlore.dev>
References: <473778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473778/commits/45f2afd30ff1a77cdaa2e10c5c814cb0725d402b
X-GitHub-Login: kornholi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the latest release validated in production.

(cherry picked from commit 05a0e8615c7597919b9560d9545ae7f48cd9e136)
---
 pkgs/by-name/fo/foundationdb/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/foundationdb/package.nix b/pkgs/by-name/fo/foundationdb/package.nix
index e4c1b3f5ff0a..bc9fd69e1b73 100644
--- a/pkgs/by-name/fo/foundationdb/package.nix
+++ b/pkgs/by-name/fo/foundationdb/package.nix
@@ -15,6 +15,7 @@
   toml11,
   jemalloc,
   doctest,
+  zlib,
 }:
 let
   boost = boost186;
@@ -29,13 +30,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "foundationdb";
-  version = "7.3.42";
+  version = "7.3.68";
 
   src = fetchFromGitHub {
     owner = "apple";
     repo = "foundationdb";
     tag = version;
-    hash = "sha256-jQcm+HLai5da2pZZ7iLdN6fpQZxf5+/kkfv9OSXQ57c=";
+    hash = "sha256-OaV7YyBggeX3vrnI2EYwlWdIGRHOAeP5OZN0Rmd/dnw=";
   };
 
   patches = [
@@ -80,6 +81,7 @@ stdenv.mkDerivation rec {
     msgpack-cxx
     openssl
     toml11
+    zlib
   ];
 
   checkInputs = [ doctest ];
