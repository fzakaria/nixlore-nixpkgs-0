From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.hatch-regex-commit: 0.0.3 -> 0.0.4
Date: Tue, 30 Sep 2025 16:46:24 +0000
Message-ID: <447533.patch.3af1d1148d0b@nixpkgs.nixlore.dev>
In-Reply-To: <447533@nixpkgs.nixlore.dev>
References: <447533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447533/commits/3af1d1148d0be9a99ea2f06a10c69c59c091690e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/frankie567/hatch-regex-commit/releases/tag/v0.0.4
---
 .../python-modules/hatch-regex-commit/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/hatch-regex-commit/default.nix b/pkgs/development/python-modules/hatch-regex-commit/default.nix
index 451455b6d4c2..807aee21df30 100644
--- a/pkgs/development/python-modules/hatch-regex-commit/default.nix
+++ b/pkgs/development/python-modules/hatch-regex-commit/default.nix
@@ -3,34 +3,32 @@
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
-  pythonOlder,
+  pytest-cov-stub,
 }:
 
 buildPythonPackage rec {
   pname = "hatch-regex-commit";
-  version = "0.0.3";
+  version = "0.0.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "frankie567";
     repo = "hatch-regex-commit";
     tag = "v${version}";
-    hash = "sha256-E0DIBBaDmTCsZQ41NcjcbzgJ16BwhdexlrGWBdf77oA=";
+    hash = "sha256-xdt3qszigdCudt2+EpUZPkJzL+XQ6TnVEAMm0sV3zwY=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'dynamic = ["version"]' 'version = "${version}"' \
-      --replace-fail ', "hatch-regex-commit"' "" \
-      --replace-fail " --cov-report=term-missing --cov-config=pyproject.toml --cov=hatch_regex_commit --cov=tests" ""
+      --replace-fail 'dynamic = ["version"]' 'version = "${version}"'
   '';
 
   build-system = [ hatchling ];
 
   dependencies = [ hatchling ];
 
+  nativeCheckInputs = [ pytest-cov-stub ];
+
   # Module has no tests
   doCheck = false;
 
@@ -39,6 +37,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Hatch plugin to create a commit and tag when bumping version";
     homepage = "https://github.com/frankie567/hatch-regex-commit";
+    changelog = "https://github.com/frankie567/hatch-regex-commit/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
