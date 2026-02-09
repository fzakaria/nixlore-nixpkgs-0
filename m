From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] dovecot_pigeonhole: enable LDAP by default
Date: Mon, 09 Feb 2026 09:59:49 +0000
Message-ID: <488676.patch.2ac22603fb59@nixpkgs.nixlore.dev>
In-Reply-To: <488676@nixpkgs.nixlore.dev>
References: <488676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488676/commits/2ac22603fb5935cdbed162feae564c46ad7a1b01
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jappie3 <jappie3+git@jappie.dev>
---
 pkgs/by-name/do/dovecot_pigeonhole/generic.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/dovecot_pigeonhole/generic.nix b/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
index 430e5ba477fd..c49aa382b0b1 100644
--- a/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
+++ b/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
@@ -11,6 +11,9 @@
   fetchzip,
   dovecot,
   openssl,
+  withLDAP ? true,
+  cyrus_sasl,
+  openldap,
 }:
 let
   dovecotMajorMinor = lib.versions.majorMinor dovecot.version;
@@ -32,6 +35,10 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     dovecot
     openssl
+  ]
+  ++ lib.optionals withLDAP [
+    cyrus_sasl
+    openldap
   ];
 
   preConfigure = ''
@@ -47,7 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-dovecot=${dovecot}/lib/dovecot"
     "--with-moduledir=${placeholder "out"}/lib/dovecot/modules"
     "--without-dovecot-install-dirs"
-  ];
+  ]
+  ++ lib.optional withLDAP "--with-ldap";
 
   enableParallelBuilding = true;
 
