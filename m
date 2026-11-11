From: "Angel J" <78835633+iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.icalendar: 7.2.2 -> 7.3.0
Date: Wed, 11 Nov 2026 00:43:21 +0000
Message-ID: <586503.patch.ce991608d03f@nixpkgs.nixlore.dev>
In-Reply-To: <586503@nixpkgs.nixlore.dev>
References: <586503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586503/commits/ce991608d03fe086ab48d83c0217c8165de0d708
X-GitHub-Login: iamanaws
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Cursor (Grok 4.7)
---
 .../python-modules/icalendar/default.nix      | 33 +++++++++++++------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/icalendar/default.nix b/pkgs/development/python-modules/icalendar/default.nix
index 6cb1431137b5..dde20d6c29b7 100644
--- a/pkgs/development/python-modules/icalendar/default.nix
+++ b/pkgs/development/python-modules/icalendar/default.nix
@@ -2,31 +2,37 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch2,
+  pyprojectVersionPatchHook,
   pythonOlder,
   hatch-vcs,
   hatchling,
   python-dateutil,
   typing-extensions,
   tzdata,
-  hypothesis,
-  pyprojectVersionPatchHook,
   pytestCheckHook,
+  pytz,
 }:
 
 buildPythonPackage (finalAttrs: {
-  version = "7.2.2";
   pname = "icalendar";
+  version = "7.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "collective";
     repo = "icalendar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QDxyMotlG50khBP9luRwoXa9YyZ5qOA/vbdHMwFXv3g=";
+    hash = "sha256-SrQ5Bfb3ZyUyYYvT9FkUs6pAwx9WGL+DdWTAn1N0RrA=";
   };
 
-  nativeBuildInputs = [
-    pyprojectVersionPatchHook
+  patches = [
+    # https://github.com/collective/icalendar/pull/1661
+    (fetchpatch2 {
+      name = "warn-on-cached-tzid-guess.patch";
+      url = "https://github.com/collective/icalendar/commit/0213619845d5ff2525de409d70dd40c0fe1d5f1f.patch?full_index=1";
+      hash = "sha256-dkzQp3nsKqdDR2sACe8imYvJyNVJzBfFXpE4gXv5oiY=";
+    })
   ];
 
   build-system = [
@@ -34,6 +40,10 @@ buildPythonPackage (finalAttrs: {
     hatchling
   ];
 
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
   dependencies = [
     python-dateutil
     tzdata
@@ -44,10 +54,12 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    hypothesis
     pytestCheckHook
+    pytz
   ];
 
+  pythonImportsCheck = [ "icalendar" ];
+
   disabledTests = [
     # AssertionError: assert {'Atlantic/Jan_Mayen'} == {'Arctic/Longyearbyen'}
     "test_dateutil_timezone_is_matched_with_tzname"
@@ -57,11 +69,12 @@ buildPythonPackage (finalAttrs: {
   enabledTestPaths = [ "src/icalendar" ];
 
   meta = {
-    changelog = "https://github.com/collective/icalendar/blob/${finalAttrs.src.tag}/CHANGES.rst";
     description = "Parser/generator of iCalendar files";
-    mainProgram = "icalendar";
     homepage = "https://github.com/collective/icalendar";
+    changelog = "https://github.com/collective/icalendar/blob/${finalAttrs.src.rev}/CHANGES.rst";
     license = lib.licenses.bsd2;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iamanaws ];
+    teams = with lib.teams; [ ngi ];
+    mainProgram = "icalendar";
   };
 })
