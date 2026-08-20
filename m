From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qrcode: modernize
Date: Thu, 20 Aug 2026 04:31:58 +0000
Message-ID: <554588.patch.c6193f2bed0c@nixpkgs.nixlore.dev>
In-Reply-To: <554588@nixpkgs.nixlore.dev>
References: <554588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554588/commits/c6193f2bed0cea894f9d34b3a32e05291d98622b
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/qrcode/default.nix         | 28 ++++++-------------
 1 file changed, 9 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/qrcode/default.nix b/pkgs/development/python-modules/qrcode/default.nix
index bc1bd5b86a4d..a38800caba5f 100644
--- a/pkgs/development/python-modules/qrcode/default.nix
+++ b/pkgs/development/python-modules/qrcode/default.nix
@@ -14,19 +14,20 @@
   # tests
   mock,
   pytestCheckHook,
-  qrcode,
-  testers,
+  versionCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "qrcode";
   version = "8.2";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "lincolnloop";
     repo = "python-qrcode";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-qLIYUFnBJQGidnfC0bQAkO/aUmT94uXFMeMhnUgUnfQ=";
   };
 
@@ -44,27 +45,16 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     mock
     pytestCheckHook
+    versionCheckHook
   ]
-  ++ lib.concatAttrValues optional-dependencies;
-
-  passthru.tests = {
-    version = testers.testVersion {
-      package = qrcode;
-      command = "qr --version";
-    };
-  };
-
-  disabledTests = lib.optionals (pythonAtLeast "3.12") [ "test_change" ] ++ [
-    # Attempts to open a file which doesn't exist in sandbox
-    "test_piped"
-  ];
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   meta = {
     description = "Python QR Code image generator";
     mainProgram = "qr";
     homepage = "https://github.com/lincolnloop/python-qrcode";
-    changelog = "https://github.com/lincolnloop/python-qrcode/blob/v${version}/CHANGES.rst";
+    changelog = "https://github.com/lincolnloop/python-qrcode/blob/v${finalAttrs.version}/CHANGES.rst";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ attila ];
   };
-}
+})
