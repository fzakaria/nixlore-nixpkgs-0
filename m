From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bakelite: enable structuredAttrs, enable strictDeps
Date: Mon, 23 Nov 2026 15:12:33 +0000
Message-ID: <592156.patch.bf6a3c8f37c3@nixpkgs.nixlore.dev>
In-Reply-To: <592156@nixpkgs.nixlore.dev>
References: <592156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592156/commits/bf6a3c8f37c3268406afdbca258888c0e8b5d103
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bakelite/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ba/bakelite/package.nix b/pkgs/by-name/ba/bakelite/package.nix
index 299c4b8e4a4b..987ec25ef4da 100644
--- a/pkgs/by-name/ba/bakelite/package.nix
+++ b/pkgs/by-name/ba/bakelite/package.nix
@@ -16,11 +16,13 @@ stdenv.mkDerivation {
     hash = "sha256-rRJrtCcgfbqC/4qQiTVeUUcPqoJlNfitYRqIO58AmpA=";
   };
 
-  preBuild = ''
+  strictDeps = true;
+
+  makeFlags = [
     # pipe2() is only exposed with _GNU_SOURCE
     # Upstream makefile explicitly uses -O3 to improve SHA-3 performance
-    makeFlagsArray+=( CFLAGS="-D_GNU_SOURCE -g -O3" )
-  '';
+    "CFLAGS=-D_GNU_SOURCE -g -O3"
+  ];
 
   installPhase = ''
     mkdir -p $out/bin
@@ -33,6 +35,8 @@ stdenv.mkDerivation {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/richfelker/bakelite";
     description = "Incremental backup with strong cryptographic confidentality";
