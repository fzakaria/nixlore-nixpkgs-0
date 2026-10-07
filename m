From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] python3Packages.logfire: 4.37.0 -> 4.41.0
Date: Wed, 07 Oct 2026 18:13:03 +0000
Message-ID: <571450.patch.4107c2eb48f1@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/4107c2eb48f148646f3258eb297148ca20fdbc1a
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://logfire.pydantic.dev/docs/release-notes
---
 .../python-modules/logfire/default.nix           | 16 ++--------------
 1 file changed, 2 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/logfire/default.nix b/pkgs/development/python-modules/logfire/default.nix
index 1441643ed0ac..fe194f648d4f 100644
--- a/pkgs/development/python-modules/logfire/default.nix
+++ b/pkgs/development/python-modules/logfire/default.nix
@@ -3,7 +3,6 @@
   callPackage,
   fetchFromGitHub,
   lib,
-  fetchpatch2,
 
   # build-system
   hatchling,
@@ -65,7 +64,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "logfire";
-  version = "4.37.0";
+  version = "4.41.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -73,20 +72,9 @@ buildPythonPackage (finalAttrs: {
     owner = "pydantic";
     repo = "logfire";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-o6qtMiwXcfUuYkUrM+Iy6WhtwBOLK3q/nqPDC5QMmg0=";
+    hash = "sha256-0k0xfsnNwtdmI8Pfh6kBhTwG8J31ybsd7mN9vjsIwk4=";
   };
 
-  patches = [
-    # https://github.com/pydantic/logfire/pull/2042
-    (fetchpatch2 {
-      url = "https://github.com/pydantic/logfire/commit/c7ff8beec3a674a2b096fcd9395159723de4cc67.patch";
-      hash = "sha256-HdPT1cYOUiyjJBUYC5yoVRjC+gWyCMvo1MpOSL32lPM=";
-      excludes = [
-        "uv.lock"
-      ];
-    })
-  ];
-
   build-system = [ hatchling ];
 
   dependencies = [
