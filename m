From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bump-my-version: 1.2.7 -> 1.6.7
Date: Fri, 30 Oct 2026 21:35:26 +0000
Message-ID: <581147.patch.d16cb85c8d99@nixpkgs.nixlore.dev>
In-Reply-To: <581147@nixpkgs.nixlore.dev>
References: <581147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581147/commits/d16cb85c8d99ebf0b0a8662f719e0a68336373c4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/callowayproject/bump-my-version/releases/tag/1.6.7
---
 .../python-modules/bump-my-version/default.nix      | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bump-my-version/default.nix b/pkgs/development/python-modules/bump-my-version/default.nix
index 1a9e82417e41..41ef110098c3 100644
--- a/pkgs/development/python-modules/bump-my-version/default.nix
+++ b/pkgs/development/python-modules/bump-my-version/default.nix
@@ -9,7 +9,7 @@
 
   # dependencies
   click,
-  httpx,
+  httpx2,
   pydantic,
   pydantic-settings,
   questionary,
@@ -31,14 +31,14 @@
 
 buildPythonPackage rec {
   pname = "bump-my-version";
-  version = "1.2.7";
+  version = "1.6.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "callowayproject";
     repo = "bump-my-version";
     tag = version;
-    hash = "sha256-fqbh1Ul1TzB2/HkTTlGFoUO6/hLNLNykcXjNb6I+Kpc=";
+    hash = "sha256-yg4LrqyTos7xJFu29m9E3BGx21kMFsviZD9L2uQWxXI=";
   };
 
   build-system = [
@@ -48,7 +48,7 @@ buildPythonPackage rec {
 
   dependencies = [
     click
-    httpx
+    httpx2
     pydantic
     pydantic-settings
     questionary
@@ -80,6 +80,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "bumpversion" ];
 
+  disabledTests = [
+    # Tests want  echo
+    "test_no_shell_expansion_of_args"
+  ];
+
   meta = {
     description = "Small command line tool to update version";
     longDescription = ''
