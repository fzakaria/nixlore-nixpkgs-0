From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.groq: migrate to finalAttrs
Date: Fri, 28 Aug 2026 22:55:36 +0000
Message-ID: <557536.patch.1b085e84063e@nixpkgs.nixlore.dev>
In-Reply-To: <557536@nixpkgs.nixlore.dev>
References: <557536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557536/commits/1b085e84063ec958dfe0f343f7dc9ffca1c201c9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/groq/default.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/groq/default.nix b/pkgs/development/python-modules/groq/default.nix
index d5a10003fc38..a3c6fd6f4674 100644
--- a/pkgs/development/python-modules/groq/default.nix
+++ b/pkgs/development/python-modules/groq/default.nix
@@ -20,7 +20,7 @@
   typing-extensions,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "groq";
   version = "1.7.0";
   pyproject = true;
@@ -28,14 +28,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "groq";
     repo = "groq-python";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-GqGiD4gwroz5i0W2MewgId+bliPTmmSGR/zMs9EV7q8=";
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
