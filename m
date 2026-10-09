From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] alerta: build from GitHub instead of PyPi
Date: Fri, 09 Oct 2026 07:41:19 +0000
Message-ID: <572038.patch.b5e541d53260@nixpkgs.nixlore.dev>
In-Reply-To: <572038@nixpkgs.nixlore.dev>
References: <572038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572038/commits/b5e541d532601d9620e9b7f395544c8f53733f21
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alerta/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/al/alerta/package.nix b/pkgs/by-name/al/alerta/package.nix
index 807cff91afe5..89a72f19a0e2 100644
--- a/pkgs/by-name/al/alerta/package.nix
+++ b/pkgs/by-name/al/alerta/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   python3,
-  fetchPypi,
+  fetchFromGitHub,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -9,9 +9,11 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   version = "8.5.3";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit (finalAttrs) pname version;
-    hash = "sha256-ePvT2icsgv+io5aDDUr1Zhfodm4wlqh/iqXtNkFhS10=";
+  src = fetchFromGitHub {
+    owner = "alerta";
+    repo = "python-alerta-client";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-6J5BL+Tn3VoDq+K2jEGiqjd9k73qnsw2ctAIc/MrJLQ=";
   };
 
   build-system = with python3.pkgs; [ setuptools ];
@@ -24,8 +26,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     tabulate
   ];
 
-  doCheck = true;
-
   pythonImportsCheck = [ "alertaclient" ];
 
   nativeCheckInputs = with python3.pkgs; [
@@ -38,7 +38,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   meta = {
     homepage = "https://alerta.io";
-    description = "Alerta Monitoring System command-line interface";
+    description = "Monitoring System command-line interface";
     mainProgram = "alerta";
     license = lib.licenses.asl20;
   };
