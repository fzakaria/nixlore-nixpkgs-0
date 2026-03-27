From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dovecot_2_4: 2.4.2 -> 2.4.3
Date: Fri, 27 Mar 2026 15:45:22 +0000
Message-ID: <504136.patch.a651cca44080@nixpkgs.nixlore.dev>
In-Reply-To: <504136@nixpkgs.nixlore.dev>
References: <504136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504136/commits/a651cca44080248e803b95051ea52e5881512f6b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://dovecot.org/mailman3/archives/list/dovecot-news@dovecot.org/thread/IKIHZX77IPTGSP5WBIPJUOFBUQFKVPE7/
---
 pkgs/by-name/do/dovecot/2.4.nix     | 4 ++--
 pkgs/by-name/do/dovecot/generic.nix | 6 ------
 2 files changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/do/dovecot/2.4.nix b/pkgs/by-name/do/dovecot/2.4.nix
index 388cb6101cc4..7421368e2a3e 100644
--- a/pkgs/by-name/do/dovecot/2.4.nix
+++ b/pkgs/by-name/do/dovecot/2.4.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "2.4.2";
-  hash = "sha256-uOW0gOernPRb+3fkupTISiQ34An0HEMFrdH0mjmFLKQ=";
+  version = "2.4.3";
+  hash = "sha256-NTtQMHK/IzAYHKb1lxClUUJkyJpeLo7mKRCAR1GaUTo=";
   patches = _: [
     # Fix loading extended modules.
     ./load-extended-modules.patch
diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
index 6bdba0038bc6..9faabe9b5a49 100644
--- a/pkgs/by-name/do/dovecot/generic.nix
+++ b/pkgs/by-name/do/dovecot/generic.nix
@@ -106,12 +106,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-liconv";
 
-  postConfigure = lib.optionalString (lib.strings.versionAtLeast version "2.4") ''
-    substituteInPlace src/lib-regex/Makefile --replace-fail \
-      "test_regex_DEPENDENCIES = libdregex.la \$(LIBPCRE_LIBS)" \
-      "test_regex_DEPENDENCIES = libdregex.la"
-  '';
-
   postPatch = ''
     sed -i -E \
       -e 's!/bin/sh\b!${stdenv.shell}!g' \
