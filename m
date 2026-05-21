From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] python3Packages.git-url-parse: modernize and migrate to pyproject
Date: Thu, 21 May 2026 23:48:37 +0000
Message-ID: <522840.patch.5aef59777692@nixpkgs.nixlore.dev>
In-Reply-To: <522840@nixpkgs.nixlore.dev>
References: <522840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522840/commits/5aef59777692848f685960b28c734ce772eab1e9
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/git-url-parse/default.nix  | 76 +++++++++++--------
 1 file changed, 43 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/python-modules/git-url-parse/default.nix b/pkgs/development/python-modules/git-url-parse/default.nix
index dd28d7c36390..de54b5778070 100644
--- a/pkgs/development/python-modules/git-url-parse/default.nix
+++ b/pkgs/development/python-modules/git-url-parse/default.nix
@@ -4,39 +4,49 @@
   fetchFromGitHub,
   pbr,
   pytestCheckHook,
+
   pytest-cov-stub,
+  setuptools,
 }:
 
-buildPythonPackage rec {
-  pname = "git-url-parse";
-  version = "1.2.2";
-  format = "setuptools";
-
-  src = fetchFromGitHub {
-    owner = "coala";
-    repo = "git-url-parse";
-    rev = version;
-    hash = "sha256-+0V/C3wE02ppdDGn7iqdvmgsUwTR7THUakUilvkzoYg=";
-  };
-
-  # Manually set version because prb wants to get it from the git
-  # upstream repository (and we are installing from tarball instead)
-  env.PBR_VERSION = version;
-
-  propagatedBuildInputs = [ pbr ];
-
-  pythonImportsCheck = [ "giturlparse" ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-cov-stub
-  ];
-
-  meta = {
-    description = "Simple GIT URL parser";
-    homepage = "https://github.com/coala/git-url-parse";
-    changelog = "https://github.com/coala/git-url-parse/blob/${src.rev}/CHANGELOG.rst";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
+buildPythonPackage (
+  finalAttrs:
+  let
+    inherit (finalAttrs) version;
+  in
+  {
+    pname = "git-url-parse";
+    version = "1.2.2";
+    pyproject = true;
+
+    src = fetchFromGitHub {
+      owner = "coala";
+      repo = "git-url-parse";
+      tag = version;
+      hash = "sha256-+0V/C3wE02ppdDGn7iqdvmgsUwTR7THUakUilvkzoYg=";
+    };
+
+    # Manually set version because prb wants to get it from the git
+    # upstream repository (and we are installing from tarball instead)
+    env.PBR_VERSION = version;
+
+    build-system = [ setuptools ];
+
+    dependencies = [ pbr ];
+
+    pythonImportsCheck = [ "giturlparse" ];
+
+    nativeCheckInputs = [
+      pytestCheckHook
+      pytest-cov-stub
+    ];
+
+    meta = {
+      description = "Simple GIT URL parser";
+      homepage = "https://github.com/coala/git-url-parse";
+      changelog = "https://github.com/coala/git-url-parse/blob/${version}/CHANGELOG.rst";
+      license = lib.licenses.mit;
+      maintainers = [ ];
+    };
+  }
+)
