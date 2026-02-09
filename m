From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/13] dovecot: fix build on darwin
Date: Mon, 09 Feb 2026 09:59:51 +0000
Message-ID: <488676.patch.7dd7ed5088f6@nixpkgs.nixlore.dev>
In-Reply-To: <488676@nixpkgs.nixlore.dev>
References: <488676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488676/commits/7dd7ed5088f66fdc77678a5f870de478df6e1469
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dovecot/generic.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/do/dovecot/generic.nix b/pkgs/by-name/do/dovecot/generic.nix
index 505e9e893de2..c9fc80dc6b47 100644
--- a/pkgs/by-name/do/dovecot/generic.nix
+++ b/pkgs/by-name/do/dovecot/generic.nix
@@ -103,6 +103,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  env.NIX_LDFLAGS = lib.optionalString stdenv.hostPlatform.isDarwin "-liconv";
+
   postConfigure = lib.optionalString (lib.strings.versionAtLeast version "2.4") ''
     substituteInPlace src/lib-regex/Makefile --replace-fail \
       "test_regex_DEPENDENCIES = libdregex.la \$(LIBPCRE_LIBS)" \
@@ -138,6 +140,10 @@ stdenv.mkDerivation (finalAttrs: {
     export systemdsystemunitdir=$out/etc/systemd/system
   '';
 
+  preBuild = lib.optionalString (lib.strings.versionOlder version "2.4" && stdenv.isDarwin) ''
+    export NIX_LDFLAGS="$NIX_LDFLAGS -undefined dynamic_lookup"
+  '';
+
   # We need this for sysconfdir, see remark below.
   installFlags = [ "DESTDIR=$(out)" ];
 
