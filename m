From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] npiet: 1.3g -> 1.3h
Date: Sun, 22 Nov 2026 14:11:14 +0000
Message-ID: <591744.patch.d678562fc557@nixpkgs.nixlore.dev>
In-Reply-To: <591744@nixpkgs.nixlore.dev>
References: <591744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591744/commits/d678562fc5572a72e97e7f31bac6dc6ac0315d7d
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `-std=gnu17` flag is no longer needed with this new version.
The ChangeLog file mentions this:

> added a patch from nick (nick@kousu.ca) to support modern compilers. lazy me - thank's a lot!
---
 pkgs/by-name/np/npiet/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/np/npiet/package.nix b/pkgs/by-name/np/npiet/package.nix
index 3fb83f5abc01..7591be38a49a 100644
--- a/pkgs/by-name/np/npiet/package.nix
+++ b/pkgs/by-name/np/npiet/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "npiet";
-  version = "1.3g";
+  version = "1.3h";
 
   src = fetchurl {
     url = "https://www.bertnase.de/npiet/npiet-${finalAttrs.version}.tar.gz";
-    hash = "sha256-Tcs8l4z3sklJmguRc7nBe780X6AtZLZsKW7K6qElYDA=";
+    hash = "sha256-dC/+4tLjC4TnwSIIBq5aIznCCtLCg3fGYJYc9ETNj1k=";
   };
 
   buildInputs = [
@@ -37,9 +37,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'exec wish' 'exec ${tk}/bin/wish'
   '';
 
-  # K&R-style decls clash with GCC 15's default of -std=gnu23.
-  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
-
   strictDeps = true;
 
   passthru.tests =
