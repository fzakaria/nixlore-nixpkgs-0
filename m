From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python3Packages.hass-nabucasa: 2.7.0 -> 2.8.1
Date: Fri, 06 Nov 2026 01:23:44 +0000
Message-ID: <583840.patch.da803084399a@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/da803084399aab85c19d3d9048c1b6c8ddca15e8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nabucasa/hass-nabucasa/compare/2.7.0...2.8.1

Changelog: https://github.com/NabuCasa/hass-nabucasa/releases/tag/2.8.1
---
 .../python-modules/hass-nabucasa/default.nix         | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/hass-nabucasa/default.nix b/pkgs/development/python-modules/hass-nabucasa/default.nix
index 9cdb5a41c542..1a0a4862ede4 100644
--- a/pkgs/development/python-modules/hass-nabucasa/default.nix
+++ b/pkgs/development/python-modules/hass-nabucasa/default.nix
@@ -31,7 +31,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hass-nabucasa";
-  version = "2.7.0";
+  version = "2.8.1";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -40,12 +40,13 @@ buildPythonPackage (finalAttrs: {
     owner = "nabucasa";
     repo = "hass-nabucasa";
     tag = finalAttrs.version;
-    hash = "sha256-neW9v4o0Au9+AYmfzDoGXHOLMvHzQcloinmaZ7O98HY=";
+    hash = "sha256-awOFbUu2Rh/Fy6BPvUGAt2/+7UodPp0mPwNozWjw9cA=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "0.0.0" "${finalAttrs.version}"
+      --replace-fail "0.0.0" "${finalAttrs.version}" \
+      --replace-fail "timeout = 5" "timeout = 30"
   '';
 
   build-system = [ setuptools ];
@@ -83,11 +84,6 @@ buildPythonPackage (finalAttrs: {
     xmltodict
   ];
 
-  disabledTests = [
-    # snapshot formatting changed
-    "test_subscribe_and_publish"
-  ];
-
   pythonImportsCheck = [ "hass_nabucasa" ];
 
   meta = {
