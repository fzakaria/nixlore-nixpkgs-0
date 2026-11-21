From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pypitoken: migrate to finalAttrs
Date: Sat, 21 Nov 2026 09:36:10 +0000
Message-ID: <591223.patch.2dba438f6344@nixpkgs.nixlore.dev>
In-Reply-To: <591223@nixpkgs.nixlore.dev>
References: <591223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591223/commits/2dba438f63446103f04a6674b026657263136e8b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pypitoken/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/pypitoken/default.nix b/pkgs/development/python-modules/pypitoken/default.nix
index 7f7c8e29d160..ec107683759f 100644
--- a/pkgs/development/python-modules/pypitoken/default.nix
+++ b/pkgs/development/python-modules/pypitoken/default.nix
@@ -12,7 +12,7 @@
   uv-dynamic-versioning,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "pypitoken";
   version = "7.2.1";
   pyproject = true;
@@ -20,13 +20,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "ewjoachim";
     repo = "pypitoken";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-0AtQH7fn4mgS+zH0RVla60u6kZb9H1xln6OsxDgSgIg=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail 'dynamic = ["version"]' 'version = "${version}"'
+      --replace-fail 'dynamic = ["version"]' 'version = "${finalAttrs.version}"'
   '';
 
   build-system = [
@@ -51,8 +51,8 @@ buildPythonPackage rec {
   meta = {
     description = "Library for generating and manipulating PyPI tokens";
     homepage = "https://pypitoken.readthedocs.io/";
-    changelog = "https://github.com/ewjoachim/pypitoken/releases/tag/${version}";
+    changelog = "https://github.com/ewjoachim/pypitoken/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
