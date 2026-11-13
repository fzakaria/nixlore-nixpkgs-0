From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] shibboleth-sp: modernize
Date: Fri, 13 Nov 2026 11:21:01 +0000
Message-ID: <587615.patch.006837b915f1@nixpkgs.nixlore.dev>
In-Reply-To: <587615@nixpkgs.nixlore.dev>
References: <587615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587615/commits/006837b915f1ee225f37c025c7c8bf1706e5853d
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

drop dead configure flags and track release tags

shibboleth-sp: build with -O2
---
 .../services/security/shibboleth-sp.nix       |  2 +-
 pkgs/by-name/sh/shibboleth-sp/package.nix     | 36 +++++++++++--------
 2 files changed, 23 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/security/shibboleth-sp.nix b/nixos/modules/services/security/shibboleth-sp.nix
index 74dd333b1ae7..acb60d92b979 100644
--- a/nixos/modules/services/security/shibboleth-sp.nix
+++ b/nixos/modules/services/security/shibboleth-sp.nix
@@ -52,7 +52,7 @@ in
       ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
-        ExecStart = "${pkgs.shibboleth-sp}/bin/shibd -F -d ${pkgs.shibboleth-sp} -c ${cfg.configFile}";
+        ExecStart = "${lib.getExe' pkgs.shibboleth-sp "shibd"} -F -d ${pkgs.shibboleth-sp} -c ${cfg.configFile}";
       };
     };
 
diff --git a/pkgs/by-name/sh/shibboleth-sp/package.nix b/pkgs/by-name/sh/shibboleth-sp/package.nix
index d48af617c37f..19de34353ad6 100644
--- a/pkgs/by-name/sh/shibboleth-sp/package.nix
+++ b/pkgs/by-name/sh/shibboleth-sp/package.nix
@@ -1,25 +1,35 @@
 {
-  lib,
-  stdenv,
-  fetchFromCodeberg,
-  fetchpatch,
   autoreconfHook,
   boost,
   fcgi,
-  openssl,
-  opensaml-cpp,
+  fetchFromCodeberg,
+  fetchpatch,
+  gitUpdater,
+  lib,
   log4shib,
+  opensaml-cpp,
+  openssl,
   pkg-config,
+  stdenv,
   xercesc,
   xml-security-c,
   xml-tooling-c,
-  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shibboleth-sp";
   version = "3.6.0";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  outputs = [
+    "out"
+    "bin"
+    "dev"
+    "doc"
+  ];
+
   src = fetchFromCodeberg {
     owner = "Shibboleth";
     repo = "cpp-sp";
@@ -55,9 +65,9 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     boost
     fcgi
-    openssl
-    opensaml-cpp
     log4shib
+    opensaml-cpp
+    openssl
     xercesc
     xml-security-c
     xml-tooling-c
@@ -65,17 +75,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   configureFlags = [
     "--without-apxs"
-    "--with-xmltooling=${xml-tooling-c}"
-    "--with-saml=${opensaml-cpp}"
     "--with-boost=${boost.dev}"
     "--with-fastcgi"
-    "--with-boost=${boost.dev}"
-    "CXXFLAGS=-std=c++14"
   ];
 
+  env.CXXFLAGS = "-std=c++14";
+
   enableParallelBuilding = true;
 
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = gitUpdater { ignoredVersions = "alpha|beta|rc"; };
 
   meta = {
     homepage = "https://shibboleth.net/products/service-provider.html";
