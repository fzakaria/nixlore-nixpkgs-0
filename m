From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.text2digits: fix build, modernize
Date: Tue, 13 Oct 2026 05:42:35 +0000
Message-ID: <573495.patch.8237a4f1fe60@nixpkgs.nixlore.dev>
In-Reply-To: <573495@nixpkgs.nixlore.dev>
References: <573495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573495/commits/8237a4f1fe60fb50fe0f1d5def85f1b24459aa3b
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/text2digits/default.nix    | 24 +++++++++----------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/text2digits/default.nix b/pkgs/development/python-modules/text2digits/default.nix
index b7d8837f60c1..3af0c77dd531 100644
--- a/pkgs/development/python-modules/text2digits/default.nix
+++ b/pkgs/development/python-modules/text2digits/default.nix
@@ -1,25 +1,23 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  pypaInstallHook,
-  setuptoolsBuildHook,
+  fetchFromGitHub,
+  setuptools,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "text2digits";
   version = "0.1.2";
-  pyproject = false;
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-AgUwIIGcuzAkjz1xo+snRZ9JB9IwDCICNb8P4HSaerA=";
+  src = fetchFromGitHub {
+    owner = "ShailChoksi";
+    repo = "text2digits";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OswtDg8ZVKJe0SaSo+4CUZdGh8fbFsr+tDntj2FLq/k=";
   };
 
-  nativeBuildInputs = [
-    pypaInstallHook
-    setuptoolsBuildHook
-  ];
+  build-system = [ setuptools ];
 
   pythonImportsCheck = [ "text2digits" ];
 
@@ -29,4 +27,4 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ getchoo ];
   };
-}
+})
