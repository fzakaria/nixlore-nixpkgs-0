From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-overseerr: 0.9.0 -> 0.10.0
Date: Thu, 05 Nov 2026 08:54:37 +0000
Message-ID: <583525.patch.d5385da83665@nixpkgs.nixlore.dev>
In-Reply-To: <583525@nixpkgs.nixlore.dev>
References: <583525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583525/commits/d5385da83665cbdde1cae94cb956ce9593129825
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/joostlek/python-overseerr/releases/tag/v0.10.0
---
 .../development/python-modules/python-overseerr/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-overseerr/default.nix b/pkgs/development/python-modules/python-overseerr/default.nix
index 8e602deb7f53..53b65ceaf08b 100644
--- a/pkgs/development/python-modules/python-overseerr/default.nix
+++ b/pkgs/development/python-modules/python-overseerr/default.nix
@@ -2,6 +2,7 @@
   lib,
   aiohttp,
   aioresponses,
+  aiointercept,
   buildPythonPackage,
   fetchFromGitHub,
   mashumaro,
@@ -17,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "python-overseerr";
-  version = "0.9.0";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "joostlek";
     repo = "python-overseerr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9sJWglF1EqwXG0Cj1hOtNE2dYTmxIZoVWHYT5I4RQu0=";
+    hash = "sha256-tpwh84c9js79X85UXI01Hv5yr1+KUatyuTkY3nNQhxs=";
   };
 
   nativeBuildInputs = [ pyprojectVersionPatchHook ];
@@ -39,6 +40,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    aiointercept
     aioresponses
     pytest-asyncio
     pytest-cov-stub
