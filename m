From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] alerta-server: 9.0.1 -> 9.1.0
Date: Fri, 09 Oct 2026 07:41:18 +0000
Message-ID: <572038.patch.007a4e5bc870@nixpkgs.nixlore.dev>
In-Reply-To: <572038@nixpkgs.nixlore.dev>
References: <572038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572038/commits/007a4e5bc870716c98fbc6c3a247644c05b66c64
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/alerta/alerta/blob/refs/tags/v9.1.0/CHANGELOG.md
---
 pkgs/by-name/al/alerta-server/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/al/alerta-server/package.nix b/pkgs/by-name/al/alerta-server/package.nix
index b774ec203cbf..63f8e1b60320 100644
--- a/pkgs/by-name/al/alerta-server/package.nix
+++ b/pkgs/by-name/al/alerta-server/package.nix
@@ -1,17 +1,19 @@
 {
   lib,
   python3,
-  fetchPypi,
+  fetchFromGitHub,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "alerta-server";
-  version = "9.0.1";
+  version = "9.1.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-v4+0l5Sx9RTxmNFnKCoKrWFl1xu1JIRZ/kiI6zi/y0I=";
+  src = fetchFromGitHub {
+    owner = "alerta";
+    repo = "alerta";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-w+DSMWrutn/8WOwIYtxFrIZ7VN5/w6jPPYhKMr+/rb4=";
   };
 
   build-system = [ python3.pkgs.setuptools_80 ];
@@ -20,6 +22,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     bcrypt
     blinker
     cryptography
+    defusedxml
     flask
     flask-compress
     flask-cors
@@ -35,6 +38,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     requests-hawk
     sentry-sdk
     setuptools
+    strenum
   ];
 
   # We can't run the tests from Nix, because they rely on the presence of a working MongoDB server
@@ -46,12 +50,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   meta = {
     homepage = "https://alerta.io";
-    description = "Alerta Monitoring System server";
+    description = "Monitoring System server";
     mainProgram = "alertad";
+    changelog = "https://github.com/alerta/alerta/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = [ ];
-    knownVulnerabilities = [
-      "CVE-2026-34400: vulnerable to SQL injection via the Postgres query parser, which built WHERE clauses by interpolating user-supplied search terms directly into SQL strings via f-strings. This issue has been patched in version 9.1.0." # 505619 in nixpkgs
-    ];
   };
 })
