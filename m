From: =?utf-8?q?=E9=AA=91=E5=A3=AB=E5=A7=AC?= <2067834160@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lark-oapi: 1.7.5 -> 1.8.0
Date: Wed, 18 Nov 2026 04:22:48 +0000
Message-ID: <589749.patch.7cbf62adfb88@nixpkgs.nixlore.dev>
In-Reply-To: <589749@nixpkgs.nixlore.dev>
References: <589749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589749/commits/7cbf62adfb8824357287b88db0c4c5df3fec3e51
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`test_stop_during_pre_ws_start_prevents_late_ws_creation` is flaky on loaded builders: `FeishuChannel.stop()` does not cancel the in-flight bot identity fetch, so the `start()` thread can block for up to 10s while the test only joins it for 2s.

https://github.com/larksuite/oapi-sdk-python/issues/159
---
 pkgs/development/python-modules/lark-oapi/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lark-oapi/default.nix b/pkgs/development/python-modules/lark-oapi/default.nix
index 50ccdf77945f..6de92f824235 100644
--- a/pkgs/development/python-modules/lark-oapi/default.nix
+++ b/pkgs/development/python-modules/lark-oapi/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lark-oapi";
-  version = "1.7.5";
+  version = "1.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "larksuite";
     repo = "oapi-sdk-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NR/6xYWrhBhAGTj09i57qqR5zIYqSJPHfoT7gBokBdc=";
+    hash = "sha256-A2cjYwa1HAMTXHfi6jPaASD++Ca8ozsDvYFv19gXIgw=";
   };
 
   build-system = [ setuptools ];
@@ -42,6 +42,13 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
+  # stop() doesn't cancel the in-flight bot identity fetch,
+  # so start() can block for up to 10s while the test only waits 2s.
+  # https://github.com/larksuite/oapi-sdk-python/issues/159
+  disabledTests = [
+    "test_stop_during_pre_ws_start_prevents_late_ws_creation"
+  ];
+
   pythonImportsCheck = [ "lark_oapi" ];
 
   meta = {
