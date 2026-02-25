From: "Joao Palharini" <joao@palharini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gimme-aws-creds: pin okta version
Date: Wed, 25 Feb 2026 15:06:22 +0000
Message-ID: <494062.patch.845273271a2d@nixpkgs.nixlore.dev>
In-Reply-To: <494062@nixpkgs.nixlore.dev>
References: <494062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494062/commits/845273271a2d0983e748e57afa8b39bf9482fca6
X-GitHub-Login: jpalharini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gimme-aws-creds/package.nix | 27 ++++++++++++++++++---
 1 file changed, 24 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gimme-aws-creds/package.nix b/pkgs/by-name/gi/gimme-aws-creds/package.nix
index 1975f835df96..f91bbe50e21f 100644
--- a/pkgs/by-name/gi/gimme-aws-creds/package.nix
+++ b/pkgs/by-name/gi/gimme-aws-creds/package.nix
@@ -3,12 +3,33 @@
   installShellFiles,
   python3,
   fetchFromGitHub,
+  fetchPypi,
   nix-update-script,
   testers,
   gimme-aws-creds,
 }:
 
-python3.pkgs.buildPythonApplication (finalAttrs: {
+let
+  python =
+    let
+      packageOverrides = _: super: {
+        # okta>=3.0.0 breaks gimme-aws-creds, need to pin to 2.9.latest
+        okta = super.okta.overridePythonAttrs (_: rec {
+          version = "2.9.13";
+          src = fetchPypi {
+            pname = "okta";
+            inherit version;
+            hash = "sha256-jY6SZ1G3+NquF5TfLsGw6T9WO4smeBYT0gXLnRDoN+8=";
+          };
+        });
+      };
+    in
+    python3.override {
+      inherit packageOverrides;
+      self = python;
+    };
+in
+python.pkgs.buildPythonApplication (finalAttrs: {
   pname = "gimme-aws-creds";
   version = "2.8.2"; # N.B: if you change this, check if overrides are still up-to-date
   format = "setuptools";
@@ -28,7 +49,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "configparser"
   ];
 
-  dependencies = with python3.pkgs; [
+  dependencies = with python.pkgs; [
     boto3
     beautifulsoup4
     ctap-keyring-device
@@ -44,7 +65,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     export PYTHON_KEYRING_BACKEND="keyring.backends.fail.Keyring"
   '';
 
-  nativeCheckInputs = with python3.pkgs; [
+  nativeCheckInputs = with python.pkgs; [
     pytestCheckHook
     responses
   ];
