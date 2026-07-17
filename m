From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pacu: 1.6.2 -> 1.7.0, drop sqlalchemy v1.4
Date: Fri, 17 Jul 2026 23:14:20 +0000
Message-ID: <543083.patch.1d2211050751@nixpkgs.nixlore.dev>
In-Reply-To: <543083@nixpkgs.nixlore.dev>
References: <543083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543083/commits/1d2211050751ea37a172b259443567887b326109
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This version supports sqlalchemy v2

* https://github.com/RhinoSecurityLabs/pacu/blob/v1.7.0/pyproject.toml#L19-L20
* https://github.com/RhinoSecurityLabs/pacu/pull/513
* part of https://github.com/NixOS/nixpkgs/issues/541099#issuecomment-4952333266
---
 pkgs/by-name/pa/pacu/package.nix | 21 +++++++--------------
 1 file changed, 7 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/pa/pacu/package.nix b/pkgs/by-name/pa/pacu/package.nix
index 64b5a12279f0..eb3d5cbaa63f 100644
--- a/pkgs/by-name/pa/pacu/package.nix
+++ b/pkgs/by-name/pa/pacu/package.nix
@@ -5,39 +5,32 @@
   python3,
 }:
 
-let
-  python = python3.override {
-    self = python;
-    packageOverrides = self: super: { sqlalchemy = super.sqlalchemy_1_4; };
-  };
-in
-python.pkgs.buildPythonApplication (finalAttrs: {
+python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "pacu";
-  version = "1.6.2";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "RhinoSecurityLabs";
     repo = "pacu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Hrks6mvvmmdCMxprB/SPlkfcSu6uyoEVtb0eUD3CALo=";
+    hash = "sha256-sW2ZfrlZiK29ON9TJLAg/YHnhM8ZtWBGCiAEQ5FIWHA=";
   };
 
   pythonRelaxDeps = [
     "dsnap"
-    "sqlalchemy-utils"
-    "sqlalchemy"
+    "botocore" # constrained in https://github.com/RhinoSecurityLabs/pacu/pull/498 to fix moto issues (mocking)
     "pycognito"
     "qrcode"
     "urllib3"
   ];
 
-  build-system = with python.pkgs; [ poetry-core ];
+  build-system = with python3.pkgs; [ poetry-core ];
 
   dependencies = [
     awscli
   ]
-  ++ (with python.pkgs; [
+  ++ (with python3.pkgs; [
     awscli
     boto3
     botocore
@@ -57,7 +50,7 @@ python.pkgs.buildPythonApplication (finalAttrs: {
     urllib3
   ]);
 
-  nativeCheckInputs = with python.pkgs; [
+  nativeCheckInputs = with python3.pkgs; [
     moto
     pytestCheckHook
   ];
