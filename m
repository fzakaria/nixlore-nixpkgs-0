From: "SkohTV" <contact@skoh.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fire: disable testFireAsyncio for Python 3.14
Date: Wed, 14 Jan 2026 13:39:04 +0000
Message-ID: <480040.patch.845a4a129e2b@nixpkgs.nixlore.dev>
In-Reply-To: <480040@nixpkgs.nixlore.dev>
References: <480040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480040/commits/845a4a129e2b14c179b7ecebb88713ffff26ddf5
X-GitHub-Login: SkohTV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fire/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/fire/default.nix b/pkgs/development/python-modules/fire/default.nix
index 8282ca1bdf13..0ba1a46dcb22 100644
--- a/pkgs/development/python-modules/fire/default.nix
+++ b/pkgs/development/python-modules/fire/default.nix
@@ -9,6 +9,7 @@
   levenshtein,
   pytestCheckHook,
   termcolor,
+  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
@@ -37,6 +38,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTests = lib.optionals (pythonAtLeast "3.14") [
+    # RuntimeError: There is no current event loop in thread 'MainThread'
+    "testFireAsyncio"
+  ];
+
   pythonImportsCheck = [ "fire" ];
 
   meta = {
