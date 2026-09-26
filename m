From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.evosax: 0.2.0 -> 0.3.1
Date: Sat, 26 Sep 2026 08:50:08 +0000
Message-ID: <567101.patch.a9468d53e3ba@nixpkgs.nixlore.dev>
In-Reply-To: <567101@nixpkgs.nixlore.dev>
References: <567101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567101/commits/a9468d53e3ba64fd551aca52deccce68110a382a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/evosax/default.nix         | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/evosax/default.nix b/pkgs/development/python-modules/evosax/default.nix
index e0de3f633427..66aa3647a67b 100644
--- a/pkgs/development/python-modules/evosax/default.nix
+++ b/pkgs/development/python-modules/evosax/default.nix
@@ -14,24 +14,24 @@
   numpy,
 
   # tests
-  # brax, (unpackaged)
-  # gymnax, (unpackaged)
+  brax,
   pytestCheckHook,
   torch,
   torchvision,
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "evosax";
-  version = "0.2.0";
+  version = "0.3.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "RobertTLange";
     repo = "evosax";
-    tag = "v.${version}";
-    hash = "sha256-ye5IHM8Pn/+BXI9kcB3W281Gna9hXV8DwsaJ9Xu06fU=";
+    tag = "v.${finalAttrs.version}";
+    hash = "sha256-iuhqlpwU4puAxzepXAixpBrLajkGNgBxXijwoNX36+8=";
   };
 
   build-system = [ setuptools ];
@@ -47,8 +47,8 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "evosax" ];
 
   nativeCheckInputs = [
-    # brax
-    # gymnax
+    brax
+    # gymnax (unpackaged)
     pytestCheckHook
     torch
     torchvision
@@ -80,8 +80,8 @@ buildPythonPackage rec {
   meta = {
     description = "Evolution Strategies in JAX";
     homepage = "https://github.com/RobertTLange/evosax";
-    changelog = "https://github.com/RobertTLange/evosax/releases/tag/v.${version}";
+    changelog = "https://github.com/RobertTLange/evosax/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
