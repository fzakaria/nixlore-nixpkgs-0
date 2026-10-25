From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicale: 3.8.3 -> 3.9.0
Date: Sun, 25 Oct 2026 19:16:09 +0000
Message-ID: <578945.patch.d49c583b26b9@nixpkgs.nixlore.dev>
In-Reply-To: <578945@nixpkgs.nixlore.dev>
References: <578945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578945/commits/d49c583b26b9535ab3b7c7ed30ecaaac3f6457c8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Kozea/Radicale/compare/v3.8.3...v3.9.0

Changelog: https://github.com/Kozea/Radicale/releases/tag/v3.9.0
---
 pkgs/by-name/ra/radicale/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/radicale/package.nix b/pkgs/by-name/ra/radicale/package.nix
index a7bf97eac03c..9479b088d394 100644
--- a/pkgs/by-name/ra/radicale/package.nix
+++ b/pkgs/by-name/ra/radicale/package.nix
@@ -7,14 +7,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "radicale";
-  version = "3.8.3";
+  version = "3.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kozea";
     repo = "Radicale";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yhmsUN9hSKPpKN9UFOpCKV/AnYcC6SgtPzgthra7/aY=";
+    hash = "sha256-BXGKobapd/sxiCO+3t6mqKe/eucGj5/tXfVnaKF6bFc=";
   };
 
   build-system = with python3.pkgs; [
@@ -35,6 +35,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     ++ libpass.optional-dependencies.argon2
     ++ libpass.optional-dependencies.bcrypt;
 
+  optional-dependencies = {
+    h2 = [ python3.pkgs.hypercorn ];
+  };
+
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = with python3.pkgs; [
@@ -51,7 +55,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   meta = {
     homepage = "https://radicale.org/v3.html";
-    changelog = "https://github.com/Kozea/Radicale/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/Kozea/Radicale/releases/tag/${finalAttrs.src.tag}";
     description = "CalDAV and CardDAV server";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
