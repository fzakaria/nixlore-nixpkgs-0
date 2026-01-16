From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.mistralai: use finalAttrs pattern
Date: Fri, 16 Jan 2026 23:54:10 +0000
Message-ID: <480854.patch.d1d81193d577@nixpkgs.nixlore.dev>
In-Reply-To: <480854@nixpkgs.nixlore.dev>
References: <480854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480854/commits/d1d81193d5777b653b7af5dfc3195330ce925ca4
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mistralai/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/mistralai/default.nix b/pkgs/development/python-modules/mistralai/default.nix
index 9af13cc9e469..6abc437a4160 100644
--- a/pkgs/development/python-modules/mistralai/default.nix
+++ b/pkgs/development/python-modules/mistralai/default.nix
@@ -9,6 +9,7 @@
   # dependencies
   eval-type-backport,
   httpx,
+  httpcore,
   invoke,
   opentelemetry-api,
   opentelemetry-exporter-otlp-proto-http,
@@ -30,7 +31,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mistralai";
   version = "1.10.1";
   pyproject = true;
@@ -38,7 +39,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "mistralai";
     repo = "client-python";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-y1et8Ez5TAge0kk/a9fA1zcgPStYf+6aO19OLhMGk/8=";
   };
 
@@ -89,11 +90,11 @@ buildPythonPackage rec {
   meta = {
     description = "Python client library for Mistral AI platform";
     homepage = "https://github.com/mistralai/client-python";
-    changelog = "https://github.com/mistralai/client-python/blob/${src.tag}/RELEASES.md";
+    changelog = "https://github.com/mistralai/client-python/blob/${finalAttrs.src.tag}/RELEASES.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       GaetanLepage
       mana-byte
     ];
   };
-}
+})
