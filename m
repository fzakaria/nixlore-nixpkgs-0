From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] isso: 0.13.0 -> 0.14.0
Date: Sat, 02 May 2026 08:19:38 +0000
Message-ID: <515781.patch.48987fc730e5@nixpkgs.nixlore.dev>
In-Reply-To: <515781@nixpkgs.nixlore.dev>
References: <515781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515781/commits/48987fc730e5262c53aa1721e034b244adad4d07
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the NixOS test.
Removes EOL node version (#515284).
---
 pkgs/by-name/is/isso/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/is/isso/package.nix b/pkgs/by-name/is/isso/package.nix
index cd8486a3de53..975ae03df330 100644
--- a/pkgs/by-name/is/isso/package.nix
+++ b/pkgs/by-name/is/isso/package.nix
@@ -4,25 +4,25 @@
   fetchFromGitHub,
   nixosTests,
   fetchNpmDeps,
-  nodejs_20,
+  nodejs,
   npmHooks,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "isso";
-  version = "0.13.0";
+  version = "0.14.0";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "posativ";
     repo = "isso";
     tag = finalAttrs.version;
-    hash = "sha256-kZNf7Rlb1DZtQe4dK1B283OkzQQcCX+pbvZzfL65gsA=";
+    hash = "sha256-8kXqqiMXxF0wCJ+AzYT8j0rjuhlXO3F6UJbump672b4=";
   };
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-RBpuhFI0hdi8bB48Pks9Ac/UdcQ/DJw+WFnNj5f7IYE=";
+    hash = "sha256-e3r5iZLmXlf5YBPGgeNBDkdgfbNcIZIXbRLyyoyJiTU=";
   };
 
   outputs = [
@@ -40,6 +40,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     itsdangerous
     jinja2
     misaka
+    mistune
     html5lib
     werkzeug
     bleach
@@ -50,7 +51,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     python3Packages.cffi
     python3Packages.sphinxHook
     python3Packages.sphinx
-    nodejs_20
+    nodejs
     npmHooks.npmConfigHook
   ];
 
