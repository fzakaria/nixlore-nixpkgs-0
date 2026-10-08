From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sssd: 2.13.1 -> 2.14.0
Date: Thu, 08 Oct 2026 08:11:54 +0000
Message-ID: <571647.patch.036e8c1b0f4a@nixpkgs.nixlore.dev>
In-Reply-To: <571647@nixpkgs.nixlore.dev>
References: <571647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571647/commits/036e8c1b0f4a9fc9db02031b5ea883317d298c89
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sssd/package.nix | 17 +++++------------
 1 file changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ss/sssd/package.nix b/pkgs/by-name/ss/sssd/package.nix
index 489f6eb38e45..f72b951e007a 100644
--- a/pkgs/by-name/ss/sssd/package.nix
+++ b/pkgs/by-name/ss/sssd/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   autoreconfHook,
   makeWrapper,
   glibc,
@@ -67,7 +66,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "sssd";
-  version = "2.13.1";
+  version = "2.14.0-beta2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -76,24 +75,20 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "SSSD";
     repo = "sssd";
     tag = finalAttrs.version;
-    hash = "sha256-f4abHqZ8ojNU4dVw1hkfEJC4asE/NamhYmOQyy368eI=";
+    hash = "sha256-90X9NRtUt0iN9mCCxpnSLqH3QXY4QRJNJJdb3Z1C+CQ=";
   };
 
   patches = [
     # Keep in mind to check /src/external/pac_responder.m4 for Kerberos compatibility before update Kerberos !!!
     # Fix Kerberos Support version for PAC responder
     #./fix-kerberos-version.patch
-
-    # Remove once a release containing this upstream fix is packaged.
-    (fetchpatch2 {
-      name = "CVE-2026-14476.patch";
-      url = "https://github.com/SSSD/sssd/commit/ba207eab76ff5253662a763b9b6e9ea42f03d31b.patch?full_index=1";
-      hash = "sha256-55V8RfIcGF49GGebg+pgCLPU9MGY2S/7PaOGIqwNL0w=";
-    })
   ];
 
   postPatch = ''
     patchShebangs ./sbus_generate.sh.in
+
+    substituteInPlace src/config/SSSDConfig/__init__.py.in \
+      --replace-fail "@datadir@" "${placeholder "out"}/share"
   '';
 
   outputs = [
@@ -152,8 +147,6 @@ stdenv.mkDerivation (finalAttrs: {
     doxygen
     (python3.withPackages (
       p: with p; [
-        setuptools
-        distutils
         python-ldap
       ]
     ))
