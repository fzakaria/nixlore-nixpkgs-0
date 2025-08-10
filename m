From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gpt-cli: 0.4.1 -> 0.4.3
Date: Sun, 10 Aug 2025 19:09:08 +0000
Message-ID: <432596.patch.564fbe424612@nixpkgs.nixlore.dev>
In-Reply-To: <432596@nixpkgs.nixlore.dev>
References: <432596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432596/commits/564fbe424612cd05b22d1556198f22de3ec40658
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kharvd/gpt-cli/releases/tag/v0.4.3
---
 pkgs/by-name/gp/gpt-cli/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gp/gpt-cli/package.nix b/pkgs/by-name/gp/gpt-cli/package.nix
index a72d1a21172c..d0bcb4129d6f 100644
--- a/pkgs/by-name/gp/gpt-cli/package.nix
+++ b/pkgs/by-name/gp/gpt-cli/package.nix
@@ -4,16 +4,17 @@
   fetchFromGitHub,
   versionCheckHook,
 }:
+
 python3Packages.buildPythonApplication rec {
   pname = "gpt-cli";
-  version = "0.4.1";
+  version = "0.4.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kharvd";
     repo = "gpt-cli";
     tag = "v${version}";
-    hash = "sha256-G8iepcjZFMTwsMhtGYmVOK9NkHXLqLet5SJWDAx1usg=";
+    hash = "sha256-BNSMxf3rhKieXYnFqVdpiHmNCDjotJUflwa6mAgsVCc=";
   };
 
   build-system = with python3Packages; [
@@ -28,6 +29,7 @@ python3Packages.buildPythonApplication rec {
     attrs
     black
     cohere
+    google-genai
     google-generativeai
     openai
     prompt-toolkit
@@ -46,7 +48,9 @@ python3Packages.buildPythonApplication rec {
     ++ [
       versionCheckHook
     ];
+
   versionCheckProgram = "${placeholder "out"}/bin/gpt";
+
   versionCheckProgramArg = "--version";
 
   meta = {
