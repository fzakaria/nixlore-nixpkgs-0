From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/73] python3Packages.serialx: expose esphome extra
Date: Wed, 06 May 2026 16:41:59 +0000
Message-ID: <517365.patch.62a8ce06c80e@nixpkgs.nixlore.dev>
In-Reply-To: <517365@nixpkgs.nixlore.dev>
References: <517365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517365/commits/62a8ce06c80e3aaa20411c47a9ad8bdfdbcea296
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/serialx/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/serialx/default.nix b/pkgs/development/python-modules/serialx/default.nix
index 9bea94f2bc35..b95486ac7663 100644
--- a/pkgs/development/python-modules/serialx/default.nix
+++ b/pkgs/development/python-modules/serialx/default.nix
@@ -1,9 +1,11 @@
 {
+  aioesphomeapi,
   buildPythonPackage,
   cargo,
   fetchFromGitHub,
   lib,
   psutil,
+  pythonAtLeast,
   pytest-asyncio,
   pytest-xdist,
   pytestCheckHook,
@@ -49,6 +51,10 @@ buildPythonPackage (finalAttrs: {
     typing-extensions
   ];
 
+  optional-dependencies.esphome = lib.optionals (pythonAtLeast "3.14") [
+    aioesphomeapi
+  ];
+
   pythonImportsCheck = [ "serialx" ];
 
   nativeCheckInputs = [
