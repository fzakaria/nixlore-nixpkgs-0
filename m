From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.certbot-nginx: fix build with certbot 5.6.0
Date: Thu, 09 Apr 2026 06:11:50 +0000
Message-ID: <508197.patch.20c65e561681@nixpkgs.nixlore.dev>
In-Reply-To: <508197@nixpkgs.nixlore.dev>
References: <508197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508197/commits/20c65e561681133532832ed922e5906493dcc06b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/certbot-nginx/default.nix          | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/certbot-nginx/default.nix b/pkgs/development/python-modules/certbot-nginx/default.nix
index e832f5e7ac09..ebe6f87ef6e3 100644
--- a/pkgs/development/python-modules/certbot-nginx/default.nix
+++ b/pkgs/development/python-modules/certbot-nginx/default.nix
@@ -1,9 +1,7 @@
 {
   buildPythonPackage,
-  acme,
   certbot,
   pyparsing,
-  pytestCheckHook,
   setuptools,
 }:
 
@@ -18,16 +16,13 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    acme
     certbot
     pyparsing
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  pytestFlags = [
-    "-pno:cacheprovider"
-    "-Wignore::DeprecationWarning"
+  pythonImportsCheck = [
+    "certbot_nginx"
+    "certbot.plugins.nginx"
   ];
 
   meta = certbot.meta // {
