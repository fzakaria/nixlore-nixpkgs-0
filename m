From: "mirdukkkkk" <karmulav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsync: 3.5.0 -> 3.5.2
Date: Sat, 07 Nov 2026 14:04:50 +0000
Message-ID: <584501.patch.190957f1efbe@nixpkgs.nixlore.dev>
In-Reply-To: <584501@nixpkgs.nixlore.dev>
References: <584501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584501/commits/190957f1efbe20fe20a941c0894300ebcb4bcb5b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5f4087226a89f90a3eb43251b9b4a1b39555a05e)
---
 pkgs/by-name/rs/rsync/package.nix | 16 ++++++----------
 1 file changed, 6 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/rs/rsync/package.nix b/pkgs/by-name/rs/rsync/package.nix
index 4c5518e09aa6..99b385d19233 100644
--- a/pkgs/by-name/rs/rsync/package.nix
+++ b/pkgs/by-name/rs/rsync/package.nix
@@ -7,6 +7,7 @@
   perl,
   python3,
   libiconv,
+  libidn2,
   zlib,
   popt,
 
@@ -28,32 +29,26 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rsync";
-  version = "3.5.0";
+  version = "3.5.2";
 
   src = fetchurl {
     # signed with key 9FEF 112D CE19 A0DC 7E88  2CB8 1BB2 4997 A853 5F6F
     url = "mirror://samba/rsync/src/rsync-${finalAttrs.version}.tar.gz";
-    hash = "sha256-x//R72U+mVQPZh5HywC3+crR7muXI5mxb5PWcmVuDTM=";
+    hash = "sha256-oQ1ZGCUlHgcPdMmN89qtGV3vTtgbSi3hYWkCauoz9sg=";
   };
 
   patches = [ ];
 
-  # Remove with the first upstream release that links t_acl against the snprintf fallback.
-  postPatch = ''
-    substituteInPlace Makefile.in \
-      --replace-fail 'T_ACL_OBJ = t_acl.o lib/acl.o' 'T_ACL_OBJ = t_acl.o lib/acl.o lib/snprintf.o'
-  '';
-
   preBuild = ''
     patchShebangs ./runtests.py ./support/rrsync
 
     # patchShebangs ignores non-executable test sources and embedded shebangs.
     substituteInPlace \
-      testsuite/{daemon-namecvt-{empty-response,newline-token},rrsync-{sender-parent-pin,symlink}}_test.py \
+      testsuite/{daemon-namecvt-{empty-response,newline-token},rrsync-{sender-parent-pin,symlink,receiver-file-arg}}_test.py \
       --replace-fail '#!/usr/bin/env python3' '#!${python3}/bin/python3'
 
     substituteInPlace \
-      testsuite/rsync-ssl-stunnel-{ca-required,hostname-check}_test.py \
+      testsuite/{rsync-ssl-type-option,rsync-ssl-stunnel-{ca-required,hostname-check}}_test.py \
       --replace-fail '#!/usr/bin/env bash' '#!${stdenv.shell}'
   '';
 
@@ -64,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libiconv
+    libidn2
     zlib
     popt
   ]
