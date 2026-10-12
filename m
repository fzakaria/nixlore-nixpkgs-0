From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kmock: 0.6 -> 0.7
Date: Mon, 12 Oct 2026 09:35:07 +0000
Message-ID: <573128.patch.b229c9c39d47@nixpkgs.nixlore.dev>
In-Reply-To: <573128@nixpkgs.nixlore.dev>
References: <573128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573128/commits/b229c9c39d479f7f7be68587e3cbb733a3ce3801
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kmock/default.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kmock/default.nix b/pkgs/development/python-modules/kmock/default.nix
index 99cd9ac584b1..55f230c80dd9 100644
--- a/pkgs/development/python-modules/kmock/default.nix
+++ b/pkgs/development/python-modules/kmock/default.nix
@@ -14,23 +14,27 @@
   yarl,
   typing-extensions,
 
+  # optional deps
+  kubernetes,
+
   # tests
   pytestCheckHook,
   pytest-asyncio,
+  pytest-mock,
   looptime,
   aresponses,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "kmock";
-  version = "0.6";
+  version = "0.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nolar";
     repo = "kmock";
     tag = finalAttrs.version;
-    hash = "sha256-qpRuSWwaPEgfE+wN1ADSyn2AbXPDzZfZ7dOf8Vw0zJA=";
+    hash = "sha256-XXJEqAIK+k+6M0mfClboQLP3D/l1u06DTJzAH10LFps=";
   };
 
   build-system = [
@@ -46,11 +50,16 @@ buildPythonPackage (finalAttrs: {
     typing-extensions
   ];
 
+  optional-dependencies = {
+    fetch = [ kubernetes ];
+  };
+
   pythonImportsCheck = [ "kmock" ];
 
   nativeCheckInputs = [
     pytestCheckHook
     pytest-asyncio
+    pytest-mock
     aresponses
     looptime
   ];
