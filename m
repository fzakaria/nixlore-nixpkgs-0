From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.stdlibs: 2026.2.26 -> 2026.9.3
Date: Fri, 04 Sep 2026 00:10:27 +0000
Message-ID: <559706.patch.54aadac28855@nixpkgs.nixlore.dev>
In-Reply-To: <559706@nixpkgs.nixlore.dev>
References: <559706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559706/commits/54aadac2885557c499c85888a69c2a5438b98da1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/omnilib/stdlibs/blob/v2026.9.3/CHANGELOG.md
---
 .../python-modules/stdlibs/default.nix        | 25 +++++++++++++------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/stdlibs/default.nix b/pkgs/development/python-modules/stdlibs/default.nix
index a8f7f1b607fd..85fe295237e0 100644
--- a/pkgs/development/python-modules/stdlibs/default.nix
+++ b/pkgs/development/python-modules/stdlibs/default.nix
@@ -3,32 +3,41 @@
   buildPythonPackage,
   fetchFromGitHub,
   flit-core,
+  moreorless,
+  unittestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "stdlibs";
-  version = "2026.2.26";
+  version = "2026.9.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "omnilib";
     repo = "stdlibs";
-    tag = "v${version}";
-    hash = "sha256-5Brb214tglEEjsJXOvEhlaJgSYCUpOGPbHkmI9AWPoM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-W2fj+hGZ5UA/XNO0CUyTbz/Wwhh3pr/2qB8Su5TdKPM=";
   };
 
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "flit_core >=4,<5" "flit_core"
+  '';
+
   build-system = [ flit-core ];
 
-  # Module has no tests
-  doCheck = false;
+  nativeCheckInputs = [
+    moreorless
+    unittestCheckHook
+  ];
 
   pythonImportsCheck = [ "stdlibs" ];
 
   meta = {
     description = "Overview of the Python stdlib";
     homepage = "https://github.com/omnilib/stdlibs";
-    changelog = "https://github.com/omnilib/stdlibs/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/omnilib/stdlibs/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
