From: =?utf-8?q?Linnea_Gr=C3=A4f?= <nea@nea.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pgsanity: fix missing test sources
Date: Sat, 14 Nov 2026 14:05:28 +0000
Message-ID: <588186.patch.bc99503ebb05@nixpkgs.nixlore.dev>
In-Reply-To: <588186@nixpkgs.nixlore.dev>
References: <588186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588186/commits/bc99503ebb057baa8c157ffaf74be51e34cb9439
X-GitHub-Login: lineargraph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pypi is missing the test sources, so we fetch from github instead
---
 pkgs/development/python-modules/pgsanity/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pgsanity/default.nix b/pkgs/development/python-modules/pgsanity/default.nix
index 34d21fab5300..e50fe412f4d2 100644
--- a/pkgs/development/python-modules/pgsanity/default.nix
+++ b/pkgs/development/python-modules/pgsanity/default.nix
@@ -1,6 +1,6 @@
 {
+  fetchFromGitHub,
   lib,
-  fetchPypi,
   buildPythonPackage,
   postgresql,
   unittestCheckHook,
@@ -12,9 +12,11 @@ buildPythonPackage (finalAttrs: {
   version = "0.3.0";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-Po/DPQpk54w1gWOL9aArN6I8dmMb7uRYxuRMI6MIDKU=";
+  src = fetchFromGitHub {
+    owner = "markdrago";
+    repo = "pgsanity";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-58AGU1wWNpARerVKXRPJoRFCbyqCT2Zeo/qEOsSle+8=";
   };
 
   postPatch = ''
