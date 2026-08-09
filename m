From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.vfblib: 0.11.1 -> 0.11.6
Date: Sun, 09 Aug 2026 13:44:00 +0000
Message-ID: <550793.patch.c648a8f049f3@nixpkgs.nixlore.dev>
In-Reply-To: <550793@nixpkgs.nixlore.dev>
References: <550793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550793/commits/c648a8f049f36369f3ae45acb0b4a38b361abaca
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vfblib/default.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/vfblib/default.nix b/pkgs/development/python-modules/vfblib/default.nix
index 5f26e0e12f0d..4f386ebd4ee9 100644
--- a/pkgs/development/python-modules/vfblib/default.nix
+++ b/pkgs/development/python-modules/vfblib/default.nix
@@ -4,8 +4,7 @@
   gitUpdater,
   buildPythonPackage,
   pytestCheckHook,
-  setuptools,
-  setuptools-scm,
+  uv-build,
   fonttools,
   orjson,
   typing-extensions,
@@ -16,24 +15,23 @@
 
 buildPythonPackage rec {
   pname = "vfblib";
-  version = "0.11.1";
+  version = "0.11.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "LucasFonts";
     repo = "vfbLib";
     tag = "v${version}";
-    hash = "sha256-AXZKJgZADE0J4WHB6pn/b6K3Jwawyq6j0tRt6HyRkpk=";
+    hash = "sha256-1FSprYKgbEEIfVC6OWRpUU/uAXXbz4RcA9xohNLZ2ok=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "setuptools-scm[toml]>=9.2.0" "setuptools-scm"
+      --replace-fail "uv_build>=0.12.1,<0.13" "uv_build"
   '';
 
   build-system = [
-    setuptools
-    setuptools-scm
+    uv-build
   ];
 
   dependencies = [
