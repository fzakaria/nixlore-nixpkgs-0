From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecasound: fix build with gcc 15
Date: Thu, 14 May 2026 17:18:23 +0000
Message-ID: <520154.patch.8025e3296b70@nixpkgs.nixlore.dev>
In-Reply-To: <520154@nixpkgs.nixlore.dev>
References: <520154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520154/commits/8025e3296b70b2f7521afdf40156f9910c701623
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ecasound/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/ec/ecasound/package.nix b/pkgs/by-name/ec/ecasound/package.nix
index 395c103a6a3c..7c2f281b203b 100644
--- a/pkgs/by-name/ec/ecasound/package.nix
+++ b/pkgs/by-name/ec/ecasound/package.nix
@@ -18,9 +18,6 @@
 }:
 
 # TODO: fix python. See configure log.
-# fix -Dnullptr=0 cludge below.
-# The error is
-# /nix/store/*-lilv-0.24.10/include/lilv-0/lilv/lilvmm.hpp:272:53: error: 'nullptr' was not declared in this scope
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ecasound";
@@ -64,7 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
   env.CXXFLAGS = "-std=c++11";
   configureFlags = [
     "--enable-liblilv"
-    "--with-extra-cppflags=-Dnullptr=0"
   ];
 
   postPatch = ''
