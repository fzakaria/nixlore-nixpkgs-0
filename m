From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] python3Packages.remarshal: 1.3.0 -> 2.1.3
Date: Tue, 14 Jul 2026 15:39:29 +0000
Message-ID: <541843.patch.638d68d5a555@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/638d68d5a555b57880196e8e9cf230d368214e7d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/remarshal-project/remarshal/releases/tag/v2.1.3
---
 .../python-modules/remarshal/default.nix         | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/remarshal/default.nix b/pkgs/development/python-modules/remarshal/default.nix
index 254be50c8641..7f1ab5ca1e09 100644
--- a/pkgs/development/python-modules/remarshal/default.nix
+++ b/pkgs/development/python-modules/remarshal/default.nix
@@ -9,10 +9,9 @@
   # propagates
   cbor2,
   colorama,
-  python-dateutil,
-  pyyaml,
-  rich-argparse,
   ruamel-yaml,
+  starlark,
+  termcolor,
   tomli,
   tomlkit,
   u-msgpack-python,
@@ -23,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "remarshal";
-  version = "1.3.0"; # test with `nix-build pkgs/pkgs-lib/format`
+  version = "2.1.3"; # test with `nix-build pkgs/pkgs-lib/tests -A formats`
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "remarshal-project";
     repo = "remarshal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/K8x6ij23pk5O1+XJdFHaGbZ47nFMbXzp+4UMO5dGp4=";
+    hash = "sha256-n+V2+xSzrBH58F10yKhDiCLvQmlPfDx6rP+ysEGpZg4=";
   };
 
   build-system = [ poetry-core ];
@@ -38,15 +37,16 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     cbor2
     colorama
-    python-dateutil
-    pyyaml
-    rich-argparse
     ruamel-yaml
+    starlark
+    termcolor
     tomli
     tomlkit
     u-msgpack-python
   ];
 
+  pythonRelaxDeps = [ "cbor2" ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
