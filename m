From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.translate-toolkit: 3.16.1 -> 3.17.5
Date: Tue, 30 Dec 2025 12:51:46 +0000
Message-ID: <475302.patch.ced6d0161bcb@nixpkgs.nixlore.dev>
In-Reply-To: <475302@nixpkgs.nixlore.dev>
References: <475302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475302/commits/ced6d0161bcb6e3502a384e1ba58e3803883148e
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
https://github.com/translate/translate/releases/tag/3.16.2
https://github.com/translate/translate/releases/tag/3.16.3
https://github.com/translate/translate/releases/tag/3.17.0
https://github.com/translate/translate/releases/tag/3.17.1
https://github.com/translate/translate/releases/tag/3.17.2
https://github.com/translate/translate/releases/tag/3.17.3
https://github.com/translate/translate/releases/tag/3.17.4
https://github.com/translate/translate/releases/tag/3.17.5
(cherry picked from commit 969b4c2320233f5c363160f440e625e2d0a2a770)
---
 .../python-modules/translate-toolkit/default.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/translate-toolkit/default.nix b/pkgs/development/python-modules/translate-toolkit/default.nix
index 75feebacc1b6..3031c3843208 100644
--- a/pkgs/development/python-modules/translate-toolkit/default.nix
+++ b/pkgs/development/python-modules/translate-toolkit/default.nix
@@ -7,7 +7,9 @@
   setuptools-scm,
 
   # dependencies
-  cwcwidth,
+  unicode-segmentation-rs,
+  urllib3,
+  tomlkit,
   lxml,
 
   # tests
@@ -28,7 +30,7 @@
 
 buildPythonPackage rec {
   pname = "translate-toolkit";
-  version = "3.16.1";
+  version = "3.17.5";
 
   pyproject = true;
 
@@ -36,16 +38,21 @@ buildPythonPackage rec {
     owner = "translate";
     repo = "translate";
     tag = version;
-    hash = "sha256-AEMqnTnnbqNsVQY0eE2ATn2NbV9jVPtfCo3Lve7MEmg=";
+    hash = "sha256-I0HpVL/bH78oFGDWkXyRvZejXzjDHXFfdPu/+iMgAQw=";
   };
 
   build-system = [ setuptools-scm ];
 
   dependencies = [
-    cwcwidth
+    unicode-segmentation-rs
+    urllib3
     lxml
   ];
 
+  optional-dependencies = {
+    toml = [ tomlkit ];
+  };
+
   nativeCheckInputs = [
     aeidon
     charset-normalizer
@@ -59,6 +66,7 @@ buildPythonPackage rec {
     pytestCheckHook
     ruamel-yaml
     syrupy
+    tomlkit
     vobject
   ];
 
