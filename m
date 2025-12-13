From: "Artem Leshchev" <matshch@avride.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protobufc: unpin protobuf version
Date: Sat, 13 Dec 2025 03:19:54 +0000
Message-ID: <470339.patch.139075330182@nixpkgs.nixlore.dev>
In-Reply-To: <470339@nixpkgs.nixlore.dev>
References: <470339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470339/commits/13907533018279848a2f249abc6faba513175bdd
X-GitHub-Login: matshch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was pinned in #344671 while 1.5.0 was broken for newer protobuf, but
new versions were already fixed.
---
 pkgs/by-name/pr/protobufc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/protobufc/package.nix b/pkgs/by-name/pr/protobufc/package.nix
index a0dac4db6ca9..ebac1b0b7083 100644
--- a/pkgs/by-name/pr/protobufc/package.nix
+++ b/pkgs/by-name/pr/protobufc/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
-  protobuf_25,
+  protobuf,
   zlib,
   buildPackages,
 }:
@@ -32,11 +32,11 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    protobuf_25
+    protobuf
     zlib
   ];
 
-  env.PROTOC = lib.getExe buildPackages.protobuf_25;
+  env.PROTOC = lib.getExe buildPackages.protobuf;
 
   meta = {
     homepage = "https://github.com/protobuf-c/protobuf-c/";
