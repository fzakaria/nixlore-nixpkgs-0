From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-frontmatter: 1.1.0 -> 1.3.0
Date: Wed, 22 Jul 2026 19:10:15 +0000
Message-ID: <544649.patch.8e40a659fe9e@nixpkgs.nixlore.dev>
In-Reply-To: <544649@nixpkgs.nixlore.dev>
References: <544649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544649/commits/8e40a659fe9e6b9ec248996b0d3aea4e07d41153
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-frontmatter/default.nix            | 47 ++++++++++++-------
 1 file changed, 29 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/python-frontmatter/default.nix b/pkgs/development/python-modules/python-frontmatter/default.nix
index ea89d3c2b2dd..a2342e797227 100644
--- a/pkgs/development/python-modules/python-frontmatter/default.nix
+++ b/pkgs/development/python-modules/python-frontmatter/default.nix
@@ -2,42 +2,53 @@
   lib,
   fetchFromGitHub,
   buildPythonPackage,
+
+  # build-system
+  uv-build,
+
+  # dependencies
   pyyaml,
-  six,
-  pytest,
-  pyaml,
+
+  # tests
+  pytestCheckHook,
+  toml,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "python-frontmatter";
-  version = "1.1.0";
-  format = "setuptools";
+  version = "1.3.0";
+  pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "eyeseast";
     repo = "python-frontmatter";
-    tag = "v${version}";
-    sha256 = "sha256-Sr0RbNVk87Zu01U7nkuPUSnl1bm6G72EZDP/eDn099s=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-b/ruWPPiKvDzMjcVhxiBtnAaMNWnWvy1v8GZxGeibyY=";
   };
 
-  propagatedBuildInputs = [
-    pyyaml
-    pyaml # yes, it's needed
-    six
+  build-system = [ uv-build ];
+
+  dependencies = [ pyyaml ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    toml
   ];
 
-  # tries to import test.test, which conflicts with module
-  # exported by python interpreter
-  doCheck = false;
-  nativeCheckInputs = [ pytest ];
+  pytestFlags = [
+    "--doctest-glob=README.md"
+    "--doctest-modules"
+  ];
 
   pythonImportsCheck = [ "frontmatter" ];
 
   meta = {
-    homepage = "https://github.com/eyeseast/python-frontmatter";
     description = "Parse and manage posts with YAML (or other) frontmatter";
+    homepage = "https://github.com/eyeseast/python-frontmatter";
+    changelog = "https://github.com/eyeseast/python-frontmatter/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ siraben ];
     platforms = lib.platforms.unix;
   };
-}
+})
