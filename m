From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bump-my-version: 1.2.7 -> 1.6.5
Date: Sun, 25 Oct 2026 12:43:14 +0000
Message-ID: <578785.patch.670544a47c84@nixpkgs.nixlore.dev>
In-Reply-To: <578785@nixpkgs.nixlore.dev>
References: <578785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578785/commits/670544a47c84277854570544de63dd2bbac11785
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the build: 1.2.7 pins click<8.4. 1.6.5 switched from httpx to httpx2.

Changelog: https://github.com/callowayproject/bump-my-version/releases/tag/1.6.5

Assisted-by: claude-opus-5-5
---
 .../python-modules/bump-my-version/default.nix      | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/bump-my-version/default.nix b/pkgs/development/python-modules/bump-my-version/default.nix
index 1a9e82417e41..d193926c2ce7 100644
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
+  version = "1.6.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "callowayproject";
     repo = "bump-my-version";
     tag = version;
-    hash = "sha256-fqbh1Ul1TzB2/HkTTlGFoUO6/hLNLNykcXjNb6I+Kpc=";
+    hash = "sha256-jUOciATMiZf6xtvgYSRZ1f/VvOQCizm1uv3ngz0tXpc=";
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
@@ -76,6 +76,11 @@ buildPythonPackage rec {
     versionCheckHook
   ];
 
+  disabledTests = [
+    # runs `echo` with an environment without PATH, so it is looked up in /bin:/usr/bin
+    "test_no_shell_expansion_of_args"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   pythonImportsCheck = [ "bumpversion" ];
