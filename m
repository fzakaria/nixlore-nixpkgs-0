From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.hs-dbus-signature: 0.7 -> 0.8.1
Date: Mon, 09 Nov 2026 02:18:26 +0000
Message-ID: <585226.patch.8b23a6d82ab9@nixpkgs.nixlore.dev>
In-Reply-To: <585226@nixpkgs.nixlore.dev>
References: <585226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585226/commits/8b23a6d82ab9740693c86b78b3556774e0f2a789
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../hs-dbus-signature/default.nix             | 30 ++++++++++++-------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/hs-dbus-signature/default.nix b/pkgs/development/python-modules/hs-dbus-signature/default.nix
index dae22d251dac..1795255ec80c 100644
--- a/pkgs/development/python-modules/hs-dbus-signature/default.nix
+++ b/pkgs/development/python-modules/hs-dbus-signature/default.nix
@@ -1,32 +1,42 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
+  setuptools,
   pytestCheckHook,
   hypothesis,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "hs-dbus-signature";
-  version = "0.7";
-  format = "setuptools";
+  version = "0.8.1";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-NNnTcSX+K8zU+sj1QBd13h7aEXN9VqltJMNWCuhgZ6I=";
+  src = fetchFromGitHub {
+    owner = "mulkieran";
+    repo = "hs-dbus-signature";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-A9+v9xO8Ne+u48Fj4Njml4V4T0alXqpkwuB6/cH3av4=";
   };
 
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    hypothesis
+  ];
+
   nativeCheckInputs = [
     pytestCheckHook
-    hypothesis
   ];
 
   pythonImportsCheck = [ "hs_dbus_signature" ];
 
   meta = {
     description = "Hypothesis Strategy for Generating Arbitrary DBus Signatures";
-    homepage = "https://github.com/stratis-storage/hs-dbus-signature";
+    homepage = "https://github.com/mulkieran/hs-dbus-signature";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ nickcao ];
   };
-}
+})
