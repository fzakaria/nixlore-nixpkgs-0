From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.transformers: 5.3.0 -> 5.5.0
Date: Sun, 29 Mar 2026 22:49:13 +0000
Message-ID: <504839.patch.acb69e47c36a@nixpkgs.nixlore.dev>
In-Reply-To: <504839@nixpkgs.nixlore.dev>
References: <504839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504839/commits/acb69e47c36a960045ce486f349aeedaba49c2b5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/huggingface/transformers/compare/v5.3.0...v5.5.0

Changelog:
https://github.com/huggingface/transformers/releases/tag/v5.5.0
---
 pkgs/development/python-modules/transformers/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/transformers/default.nix b/pkgs/development/python-modules/transformers/default.nix
index 96b532d2e57d..53d915d13f6a 100644
--- a/pkgs/development/python-modules/transformers/default.nix
+++ b/pkgs/development/python-modules/transformers/default.nix
@@ -85,6 +85,7 @@
   gitpython,
   urllib3,
   libcst,
+  tomli,
   # opentelemetry
   opentelemetry-api,
   opentelemetry-exporter-otlp,
@@ -93,14 +94,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "transformers";
-  version = "5.3.0";
+  version = "5.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "transformers";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5FzsPIG4dFTR2WgcZbdmVwwwY9Dkqu5aprl5uIIalD0=";
+    hash = "sha256-2fOCORAsQDKxp6EPe1OHysPWb/q168z6sCYg89tRXdU=";
   };
 
   build-system = [ setuptools ];
@@ -191,6 +192,10 @@ buildPythonPackage (finalAttrs: {
       urllib3
       libcst
       rich
+      tomli
+    ];
+    docs = [
+      # hf-docs-builder
     ];
     benchmark = [
       # optimum-benchmark
