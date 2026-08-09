From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.jsonpatch: migrate to pyproject
Date: Sun, 09 Aug 2026 03:42:16 +0000
Message-ID: <550684.patch.5aacebcd9eca@nixpkgs.nixlore.dev>
In-Reply-To: <550684@nixpkgs.nixlore.dev>
References: <550684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550684/commits/5aacebcd9eca53ef64b5eba79121dab6e36cb459
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jsonpatch/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jsonpatch/default.nix b/pkgs/development/python-modules/jsonpatch/default.nix
index 962ab4d756c7..2255e6fc1e36 100644
--- a/pkgs/development/python-modules/jsonpatch/default.nix
+++ b/pkgs/development/python-modules/jsonpatch/default.nix
@@ -4,12 +4,13 @@
   fetchFromGitHub,
   jsonpointer,
   pytestCheckHook,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "jsonpatch";
   version = "1.33";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stefankoegl";
@@ -18,7 +19,9 @@ buildPythonPackage rec {
     hash = "sha256-JHBB64LExzHQVoFF2xcsqGlNWX/YeEBa1M/TmfeQLWI=";
   };
 
-  propagatedBuildInputs = [ jsonpointer ];
+  build-system = [ setuptools ];
+
+  dependencies = [ jsonpointer ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
