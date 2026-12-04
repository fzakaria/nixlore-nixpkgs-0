From: "Xu Colin" <colinxu2020@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] python3Packages.linkify-it-py: 2.0.3 -> 2.2.0 Upstream Changelog: https://github.com/tsutsu3/linkify-it-py/blob/v2.2.0/CHANGELOG.md
Date: Fri, 04 Dec 2026 11:45:19 +0000
Message-ID: <597473.patch.d65ab75da976@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/d65ab75da9763a3539e895ca4ed20ea417183471
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114519.l6iTjv3IpLgMKtGbaG9Pma-o6kr7lJLkWEoZLkn-qYs@z>

Signed-off-by: Xu Colin <colinxu2020@gmail.com>
(cherry picked from commit e1cac0a2c667210130539d5803a37821713af7f2)
---
 .../python-modules/linkify-it-py/default.nix  | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/linkify-it-py/default.nix b/pkgs/development/python-modules/linkify-it-py/default.nix
index 64a371b36281..5ea6a6faa2c9 100644
--- a/pkgs/development/python-modules/linkify-it-py/default.nix
+++ b/pkgs/development/python-modules/linkify-it-py/default.nix
@@ -3,34 +3,36 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
-  uc-micro-py,
+  pytest-timeout,
   setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "linkify-it-py";
-  version = "2.0.3";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tsutsu3";
     repo = "linkify-it-py";
-    tag = "v${version}";
-    hash = "sha256-BLwIityUZDVdSbvTpLf6QUlZUavWzG/45Nfffn18/vU=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uFZBEBlM5IDN64ZydeNsUAZ2ssO4XRFPqPv5RoKEWwY=";
   };
 
-  nativeBuildInputs = [ setuptools ];
-
-  propagatedBuildInputs = [ uc-micro-py ];
+  build-system = [ setuptools ];
 
   pythonImportsCheck = [ "linkify_it" ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-timeout
+  ];
 
   meta = {
+    changelog = "https://github.com/tsutsu3/linkify-it-py/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Links recognition library with full unicode support";
     homepage = "https://github.com/tsutsu3/linkify-it-py";
     license = lib.licenses.mit;
     maintainers = [ ];
   };
-}
+})
