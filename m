From: "Lord-Valen" <lord_valen@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opentracker: 2021-02-23 -> 1.0
Date: Wed, 10 Dec 2025 04:59:05 +0000
Message-ID: <469499.patch.cb243cf5dad5@nixpkgs.nixlore.dev>
In-Reply-To: <469499@nixpkgs.nixlore.dev>
References: <469499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469499/commits/cb243cf5dad5d747a941cf7e42e2c1a711d08e42
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opentracker/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/op/opentracker/package.nix b/pkgs/by-name/op/opentracker/package.nix
index 06a138381228..651d6d0960cc 100644
--- a/pkgs/by-name/op/opentracker/package.nix
+++ b/pkgs/by-name/op/opentracker/package.nix
@@ -1,20 +1,19 @@
 {
   lib,
   stdenv,
-  fetchgit,
+  fetchzip,
   libowfat,
   zlib,
   nixosTests,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "opentracker";
-  version = "unstable-2021-08-23";
+  version = "1.0";
 
-  src = fetchgit {
-    url = "https://erdgeist.org/gitweb/opentracker";
-    rev = "110868ec4ebe60521d5a4ced63feca6a1cf0aa2a";
-    sha256 = "sha256-SuElfmk7zONolTiyg0pyvbfvyJRn3r9OrXwpTzLw8LI=";
+  src = fetchzip {
+    url = "https://erdgeist.org/arts/software/opentracker/opentracker-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-OGDWL+GJ7EG7BM4WnsFpgropbrLdBj5vg425tqW6hnA=";
   };
 
   buildInputs = [
@@ -46,4 +45,4 @@ stdenv.mkDerivation {
     mainProgram = "opentracker";
     maintainers = with maintainers; [ makefu ];
   };
-}
+})
