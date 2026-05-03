From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] awsume: enable tests
Date: Sun, 03 May 2026 15:05:37 +0000
Message-ID: <516129.patch.a359c6be52fd@nixpkgs.nixlore.dev>
In-Reply-To: <516129@nixpkgs.nixlore.dev>
References: <516129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516129/commits/a359c6be52fd58430ffae41207f7a6d2459ef1e1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awsume/package.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/aw/awsume/package.nix b/pkgs/by-name/aw/awsume/package.nix
index 46c1616848cc..c89c7e85cba7 100644
--- a/pkgs/by-name/aw/awsume/package.nix
+++ b/pkgs/by-name/aw/awsume/package.nix
@@ -3,6 +3,7 @@
   installShellFiles,
   fetchFromGitHub,
   python3Packages,
+  writableTmpDirAsHomeHook,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
@@ -47,7 +48,18 @@ python3Packages.buildPythonApplication (finalAttrs: {
     rm -f $out/bin/awsume.bat
   '';
 
-  doCheck = false;
+  preCheck = ''
+    mkdir -p $HOME/.awsume
+
+    # required for test_safe_print.py
+    touch $HOME/.awsume/config.yaml
+  '';
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+    xmltodict
+  ];
 
   meta = {
     description = "Utility for easily assuming AWS IAM roles from the command line";
