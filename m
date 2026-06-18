From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] loudmouth: 1.5.3 -> 1.5.4
Date: Thu, 18 Jun 2026 17:05:30 +0000
Message-ID: <533033.patch.1ea8ebe349fb@nixpkgs.nixlore.dev>
In-Reply-To: <533033@nixpkgs.nixlore.dev>
References: <533033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533033/commits/1ea8ebe349fb30b29ba3ce2999cc8bb4d862f45e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://mcabber.com/
---
 pkgs/by-name/lo/loudmouth/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/loudmouth/package.nix b/pkgs/by-name/lo/loudmouth/package.nix
index c5208dfa8320..91155e474d41 100644
--- a/pkgs/by-name/lo/loudmouth/package.nix
+++ b/pkgs/by-name/lo/loudmouth/package.nix
@@ -10,16 +10,18 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.5.3";
+  version = "1.5.4";
   pname = "loudmouth";
 
   src = fetchurl {
     url = "https://mcabber.com/files/loudmouth/loudmouth-${finalAttrs.version}.tar.bz2";
-    sha256 = "0b6kd5gpndl9nzis3n6hcl0ldz74bnbiypqgqa1vgb0vrcar8cjl";
+    hash = "sha256-McvJHB/dzFNGszc7j7RVlOnqnMf+NtBZXokSxHrZTQ0=";
   };
 
   configureFlags = [ "--with-ssl=openssl" ];
 
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+
   propagatedBuildInputs = [
     openssl
     libidn
@@ -30,6 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ pkg-config ];
 
   meta = {
+    changelog = "https://mcabber.com/";
     description = "Lightweight C library for the Jabber protocol";
     platforms = lib.platforms.all;
     downloadPage = "http://mcabber.com/files/loudmouth/";
