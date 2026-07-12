From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.litellm: 1.83.14 -> 1.86.0
Date: Sun, 12 Jul 2026 20:19:37 +0000
Message-ID: <541181.patch.04bb332a3365@nixpkgs.nixlore.dev>
In-Reply-To: <541181@nixpkgs.nixlore.dev>
References: <541181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541181/commits/04bb332a3365b10f8a64303a5406490af35765c0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/BerriAI/litellm/compare/v1.83.14-stable...v1.86.0

Changelog: https://github.com/BerriAI/litellm/releases/tag/v1.86.0
(cherry picked from commit db6c4dfcb7f304d726a23d2b62e9bd7f254830d2)
---
 pkgs/development/python-modules/litellm/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index 4720f405d2b8..e4b8edc8ff16 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -43,7 +43,6 @@
   python-dotenv,
   python-multipart,
   pyyaml,
-  requests,
   resend,
   restrictedpython,
   rich,
@@ -62,19 +61,19 @@
 
 buildPythonPackage rec {
   pname = "litellm";
-  version = "1.83.14";
+  version = "1.86.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "BerriAI";
     repo = "litellm";
-    tag = "v${version}-stable";
-    hash = "sha256-SZow0qof9DRlohWjT3J/NHtmhe96OLLcdHt55RQ7Zmw=";
+    tag = "v${version}";
+    hash = "sha256-uInjKBUduDAfXHg5dQj5/qqqMJhlDeTri1kULkz5unM=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build==0.10.7" "uv_build"
+      --replace-fail "uv_build==0.11.8" "uv_build"
   '';
 
   build-system = [ uv-build ];
@@ -90,7 +89,6 @@ buildPythonPackage rec {
     openai
     pydantic
     python-dotenv
-    requests
     tiktoken
     tokenizers
   ];
@@ -175,7 +173,7 @@ buildPythonPackage rec {
     updateScript = nix-update-script {
       extraArgs = [
         "--version-regex"
-        "v([0-9]+\\.[0-9]+\\.[0-9]+)-stable"
+        "v([0-9]+\\.[0-9]+\\.[0-9]+)"
       ];
     };
   };
