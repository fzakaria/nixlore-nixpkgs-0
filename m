From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.groq: migrate to finalAttrs
Date: Sun, 26 Apr 2026 11:20:22 +0000
Message-ID: <513674.patch.1b04ee188db3@nixpkgs.nixlore.dev>
In-Reply-To: <513674@nixpkgs.nixlore.dev>
References: <513674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513674/commits/1b04ee188db3ce368eb07d2cfbc7386927236d4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/groq/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/groq/default.nix b/pkgs/development/python-modules/groq/default.nix
index d38d2e3ad854..395bde670451 100644
--- a/pkgs/development/python-modules/groq/default.nix
+++ b/pkgs/development/python-modules/groq/default.nix
@@ -20,7 +20,7 @@
   typing-extensions,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "groq";
   version = "1.2.0";
   pyproject = true;
@@ -28,14 +28,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "groq";
     repo = "groq-python";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-PisqKpVM2KAlGgZDcCoFJhoib7WhuM1AkJOGYVimW0U=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "hatchling==1.26.3" \
-      "hatchling>=1.26.3"
+      --replace-fail "hatchling==1.26.3" "hatchling>=1.26.3"
   '';
 
   build-system = [
@@ -67,7 +66,7 @@ buildPythonPackage rec {
     pytestCheckHook
     respx
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
   pythonImportsCheck = [ "groq" ];
 
@@ -82,11 +81,11 @@ buildPythonPackage rec {
   meta = {
     description = "Library for the Groq API";
     homepage = "https://github.com/groq/groq-python";
-    changelog = "https://github.com/groq/groq-python/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/groq/groq-python/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       fab
       sarahec
     ];
   };
-}
+})
