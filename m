From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "cups: add `doc` output"
Date: Wed, 26 Aug 2026 05:38:06 +0000
Message-ID: <556624.patch.1bee4a4f0fb2@nixpkgs.nixlore.dev>
In-Reply-To: <556624@nixpkgs.nixlore.dev>
References: <556624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556624/commits/1bee4a4f0fb214dd441c09984ddd4d2ad5538a20
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit c346537ee0f56c1156b74eca98e86cafd91b5b2d.
Breaks http://localhost:631/ and consequently
e.g. nixosTests.printing-service; see:
https://github.com/NixOS/nixpkgs/pull/530544/commits#issuecomment-5421052562
---
 pkgs/by-name/cu/cups/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cu/cups/package.nix b/pkgs/by-name/cu/cups/package.nix
index 10abd55a5977..dd12a5dcef57 100644
--- a/pkgs/by-name/cu/cups/package.nix
+++ b/pkgs/by-name/cu/cups/package.nix
@@ -14,6 +14,7 @@
   systemdLibs,
   acl,
   gmp,
+  darwin,
   libusb1 ? null,
   gnutls ? null,
   avahi ? null,
@@ -39,7 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     "lib"
     "dev"
     "man"
-    "doc"
   ];
 
   postPatch = ''
