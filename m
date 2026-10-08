From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goobook: add versionCheckHook
Date: Thu, 08 Oct 2026 20:18:55 +0000
Message-ID: <571859.patch.71512f18704e@nixpkgs.nixlore.dev>
In-Reply-To: <571859@nixpkgs.nixlore.dev>
References: <571859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571859/commits/71512f18704e4c7e304b988aff797b8158f01d2d
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: claude-opus-5-5
---
 pkgs/by-name/go/goobook/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goobook/package.nix b/pkgs/by-name/go/goobook/package.nix
index fa0922e96001..964a6f6da258 100644
--- a/pkgs/by-name/go/goobook/package.nix
+++ b/pkgs/by-name/go/goobook/package.nix
@@ -4,6 +4,7 @@
   docutils,
   installShellFiles,
   python3Packages,
+  versionCheckHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -50,11 +51,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     installManPage goobook.1
   '';
 
-  # has no tests
-  doCheck = false;
-
   pythonImportsCheck = [ "goobook" ];
 
+  nativeCheckInputs = [ versionCheckHook ];
+
   meta = {
     description = "Access your Google contacts from the command line";
     mainProgram = "goobook";
