From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exim: 4.99.5 -> 4.100.1
Date: Mon, 21 Sep 2026 08:43:11 +0000
Message-ID: <565460.patch.5a7b728bbc75@nixpkgs.nixlore.dev>
In-Reply-To: <565460@nixpkgs.nixlore.dev>
References: <565460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565460/commits/5a7b728bbc7592bf3a946c3bc0389da36a1fd0c3
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a "backport" of #564805 which swiches Exim from 4.99 to the
4.100 release. This is due to the vulnerabilities that affect the 4.99
version: https://code.exim.org/exim/exim/releases/tag/exim-4.100.1

There are no releases which fix the security issues while also staying
on 4.99 so going to 4.100.1 on stable is the easiest way to get the
fixes on stable.
---
 pkgs/by-name/ex/exim/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exim/package.nix b/pkgs/by-name/ex/exim/package.nix
index 0da92f263656..23b7d7bb1a5d 100644
--- a/pkgs/by-name/ex/exim/package.nix
+++ b/pkgs/by-name/ex/exim/package.nix
@@ -39,11 +39,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "exim";
-  version = "4.99.5";
+  version = "4.100.1";
 
   src = fetchurl {
     url = "https://ftp.exim.org/pub/exim/exim4/exim-${finalAttrs.version}.tar.xz";
-    hash = "sha256-wtL4Ctx8cdQk/YKkZlXqotfZtMoud4g+upB2lHt+5ic=";
+    hash = "sha256-6ftB9nJKWxNtZMnRnbxfJklK+Hmj5+MZD5Fjnqp5+g0=";
   };
 
   enableParallelBuilding = true;
