From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] python3Packages.pip-tools: 7.5.3 -> 7.6.1
Date: Tue, 18 Aug 2026 19:11:33 +0000
Message-ID: <554025.patch.237e69796ed5@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/237e69796ed5b8e0f8264990b31f56089e83ac3e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/jazzband/pip-tools/releases/tag/7.6.1
---
 .../python-modules/pip-tools/default.nix      | 24 +++++--------------
 1 file changed, 6 insertions(+), 18 deletions(-)

diff --git a/pkgs/development/python-modules/pip-tools/default.nix b/pkgs/development/python-modules/pip-tools/default.nix
index 9c9a0f765e46..534823a37fa9 100644
--- a/pkgs/development/python-modules/pip-tools/default.nix
+++ b/pkgs/development/python-modules/pip-tools/default.nix
@@ -5,7 +5,6 @@
   build,
   click,
   fetchFromGitHub,
-  fetchpatch,
   pip,
   pyproject-hooks,
   pytest-mock,
@@ -17,31 +16,20 @@
   wheel,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pip-tools";
-  version = "7.5.3";
+  version = "7.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jazzband";
     repo = "pip-tools";
-    tag = "v${version}";
-    hash = "sha256-MkYGD/ropw+MLLrk4gRZZguOv5extzNNXwTy6NQnCu0=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gh1oe4Ghz492LofyT2ZLRBuQ9DKn+tYVc2EpkWJ4bfc=";
   };
 
   patches = [
     ./fix-setup-py-bad-syntax-detection.patch
-
-    (fetchpatch {
-      name = "pip-26-compat.patch";
-      url = "https://github.com/jazzband/pip-tools/commit/cbe3c692f8977270e7ae6061c8159450a73c13fe.patch";
-      excludes = [
-        "changelog.d/2379.feature.md"
-        "pyproject.toml"
-        "tox.ini"
-      ];
-      hash = "sha256-wDma1FBnWnrRln0o7HaizMIkoQey6VdQzGh+q84cHxE=";
-    })
   ];
 
   build-system = [ setuptools-scm ];
@@ -112,8 +100,8 @@ buildPythonPackage rec {
   meta = {
     description = "Keeps your pinned dependencies fresh";
     homepage = "https://github.com/jazzband/pip-tools/";
-    changelog = "https://github.com/jazzband/pip-tools/releases/tag/${version}";
+    changelog = "https://github.com/jazzband/pip-tools/releases/tag/${finalAttrs.version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ zimbatm ];
   };
-}
+})
