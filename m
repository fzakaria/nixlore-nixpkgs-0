From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.speechbrain: 1.1.0 -> 1.1.1
Date: Fri, 28 Aug 2026 12:35:16 +0000
Message-ID: <557368.patch.2f97a847a508@nixpkgs.nixlore.dev>
In-Reply-To: <557368@nixpkgs.nixlore.dev>
References: <557368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557368/commits/2f97a847a508fe92876a8f02d69c54ccfc3d7106
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/speechbrain/speechbrain/compare/v1.1.0...v1.1.1

Changelog: https://github.com/speechbrain/speechbrain/releases/tag/v1.1.1
---
 .../development/python-modules/speechbrain/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/speechbrain/default.nix b/pkgs/development/python-modules/speechbrain/default.nix
index 31b943e4ee95..cfc255e1eefa 100644
--- a/pkgs/development/python-modules/speechbrain/default.nix
+++ b/pkgs/development/python-modules/speechbrain/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pyprojectVersionPatchHook,
 
   # build-system
   setuptools,
@@ -24,20 +23,17 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "speechbrain";
-  version = "1.1.0";
+  version = "1.1.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "speechbrain";
     repo = "speechbrain";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-98g9HSCD6ahsmCSKSKIY1okYOuzUqVuJO9N9WUiZMPk=";
+    hash = "sha256-PpUnlg9/FQRm5PvVuFjA2xPi4RemKHIIN+E90NOPm1g=";
   };
 
-  nativeBuildInputs = [
-    pyprojectVersionPatchHook
-  ];
-
   build-system = [ setuptools ];
 
   dependencies = [
