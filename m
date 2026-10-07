From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] modsecurity_standalone: 2.9.12 -> 2.9.15
Date: Wed, 07 Oct 2026 15:18:01 +0000
Message-ID: <571363.patch.66a5a27e132c@nixpkgs.nixlore.dev>
In-Reply-To: <571363@nixpkgs.nixlore.dev>
References: <571363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571363/commits/66a5a27e132cfbee83febc41c9805e700f79c283
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/owasp-modsecurity/ModSecurity/releases/tag/v2.9.13
https://github.com/owasp-modsecurity/ModSecurity/releases/tag/v2.9.14
https://github.com/owasp-modsecurity/ModSecurity/releases/tag/v2.9.15

2.9.15 fixes GHSA-cxqf-vgrr-xxrv, GHSA-2vqc-36qp-ccmw,
GHSA-jx3r-phvx-2jmj, GHSA-qrch-pjfr-9g47, GHSA-4j47-8qcr-jf59 and
GHSA-5pww-8rfg-9crf. 2.9.14 removes the deprecated
REQBODY_PROCESSOR_ERROR and REQBODY_PROCESSOR_ERROR_MSG variables.

Upstream now vendors libinjection as a git submodule, so fetch
submodules. Makefile.am.patch still applies.

2.9.13 also removes the NGINX connector from v2. Drop the nginx output,
which held a copy of the source tree for building that connector;
nothing in Nixpkgs uses it, and nginxModules.modsecurity builds on
libmodsecurity 3.x instead.

Built on x86_64-linux with Lua disabled (the default) and with
luaSupport on the existing Lua 5.2 input; the upstream check and the
mlogc version check passed for both.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/mo/modsecurity_standalone/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/mo/modsecurity_standalone/package.nix b/pkgs/by-name/mo/modsecurity_standalone/package.nix
index 58c5e5c69cfe..c33ff3841b16 100644
--- a/pkgs/by-name/mo/modsecurity_standalone/package.nix
+++ b/pkgs/by-name/mo/modsecurity_standalone/package.nix
@@ -23,13 +23,14 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "modsecurity";
-  version = "2.9.12";
+  version = "2.9.15";
 
   src = fetchFromGitHub {
     owner = "owasp-modsecurity";
     repo = "modsecurity";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-scMOiu8oI3+VcXe05gLNQ8ILmnP4iwls8ZZ9r+3ei5Y=";
+    fetchSubmodules = true;
+    hash = "sha256-gxR4OpY0Z9X0o0Bt3Oq921x1djxIUSCCwdXxI2CmhoM=";
   };
 
   nativeBuildInputs = [
@@ -60,10 +61,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  outputs = [
-    "out"
-    "nginx"
-  ];
   patches = [
     # by default modsecurity's install script copies compiled output to httpd's modules folder
     # this patch removes those lines
@@ -73,11 +70,6 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = true;
   nativeCheckInputs = [ perl ];
 
-  postInstall = ''
-    mkdir -p $nginx
-    cp -R * $nginx
-  '';
-
   doInstallCheck = true;
   nativeInstallCheckInputs = [
     versionCheckHook
