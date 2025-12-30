From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.chalice: cleanup
Date: Tue, 30 Dec 2025 21:45:39 +0000
Message-ID: <475421.patch.38694ab5659e@nixpkgs.nixlore.dev>
In-Reply-To: <475421@nixpkgs.nixlore.dev>
References: <475421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475421/commits/38694ab5659efa3f4887f5f8a336802d74b8e953
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chalice/default.nix        | 26 +++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/chalice/default.nix b/pkgs/development/python-modules/chalice/default.nix
index bf543b4d6eac..9ce790fb95b4 100644
--- a/pkgs/development/python-modules/chalice/default.nix
+++ b/pkgs/development/python-modules/chalice/default.nix
@@ -1,24 +1,25 @@
 {
   lib,
-  attrs,
-  botocore,
   buildPythonPackage,
-  click,
   fetchFromGitHub,
-  hypothesis,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  botocore,
+  click,
   inquirer,
   jmespath,
-  mypy-extensions,
   pip,
-  pytestCheckHook,
   pyyaml,
-  requests,
-  setuptools,
   six,
-  typing-extensions,
-  watchdog,
+
+  # tests
+  hypothesis,
+  pytestCheckHook,
+  requests,
   websocket-client,
-  wheel,
 }:
 
 buildPythonPackage rec {
@@ -42,9 +43,8 @@ buildPythonPackage rec {
     jmespath
     pip
     pyyaml
-    setuptools
+    # setuptools
     six
-    wheel
   ];
 
   nativeCheckInputs = [
