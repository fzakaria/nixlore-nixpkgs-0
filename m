From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] tests.overriding: rename local variable python-package-stub -> package-stub
Date: Sat, 25 Oct 2025 06:01:50 +0000
Message-ID: <455462.patch.db3a787f4dad@nixpkgs.nixlore.dev>
In-Reply-To: <455462@nixpkgs.nixlore.dev>
References: <455462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455462/commits/db3a787f4dadf653005a9dfdd639fb0e0b6c05b3
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/overriding.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/test/overriding.nix b/pkgs/test/overriding.nix
index a41400d0d6c1..57f260492358 100644
--- a/pkgs/test/overriding.nix
+++ b/pkgs/test/overriding.nix
@@ -390,7 +390,7 @@ let
 
   tests-python =
     let
-      python-package-stub = pkgs.python3Packages.callPackage (
+      package-stub = pkgs.python3Packages.callPackage (
         {
           buildPythonPackage,
           emptyDirectory,
@@ -418,17 +418,17 @@ let
     in
     {
       overridePythonAttrs = {
-        expr = (applyOverridePythonAttrs python-package-stub).overridePythonAttrsFlag;
+        expr = (applyOverridePythonAttrs package-stub).overridePythonAttrsFlag;
         expected = 1;
       };
       overridePythonAttrs-nested = {
         expr =
-          (applyOverridePythonAttrs (applyOverridePythonAttrs python-package-stub)).overridePythonAttrsFlag;
+          (applyOverridePythonAttrs (applyOverridePythonAttrs package-stub)).overridePythonAttrsFlag;
         expected = 2;
       };
       overrideAttrs-overridePythonAttrs-test-overrideAttrs = {
         expr = {
-          inherit (applyOverridePythonAttrs (overrideAttrsFooBar python-package-stub))
+          inherit (applyOverridePythonAttrs (overrideAttrsFooBar package-stub))
             FOO
             BAR
             ;
@@ -440,15 +440,15 @@ let
       };
       overrideAttrs-overridePythonAttrs-test-overridePythonAttrs = {
         expr =
-          (applyOverridePythonAttrs (overrideAttrsFooBar python-package-stub)) ? overridePythonAttrsFlag;
+          (applyOverridePythonAttrs (overrideAttrsFooBar package-stub)) ? overridePythonAttrsFlag;
         expected = true;
       };
       overrideAttrs-overridePythonAttrs-test-commutation = {
-        expr = overrideAttrsFooBar (applyOverridePythonAttrs python-package-stub);
-        expected = applyOverridePythonAttrs (overrideAttrsFooBar python-package-stub);
+        expr = overrideAttrsFooBar (applyOverridePythonAttrs package-stub);
+        expected = applyOverridePythonAttrs (overrideAttrsFooBar package-stub);
       };
       chain-of-overrides = rec {
-        expr = lib.pipe python-package-stub [
+        expr = lib.pipe package-stub [
           (p: p.overrideAttrs { inherit (expected) a; })
           (p: p.overridePythonAttrs { inherit (expected) b; })
           (p: p.overrideAttrs { inherit (expected) c; })
