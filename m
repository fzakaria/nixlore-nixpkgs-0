From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.html-sanitizer: migrate to finalAttrs
Date: Wed, 28 Oct 2026 02:50:34 +0000
Message-ID: <579903.patch.0d445d53b3eb@nixpkgs.nixlore.dev>
In-Reply-To: <579903@nixpkgs.nixlore.dev>
References: <579903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579903/commits/0d445d53b3eb4581cca3eb437e98505ba96a3d1d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove grouping from inputs
---
 .../python-modules/html-sanitizer/default.nix  | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/html-sanitizer/default.nix b/pkgs/development/python-modules/html-sanitizer/default.nix
index 23f5e4dead21..8988b59ec4d0 100644
--- a/pkgs/development/python-modules/html-sanitizer/default.nix
+++ b/pkgs/development/python-modules/html-sanitizer/default.nix
@@ -1,21 +1,15 @@
 {
   lib,
+  beautifulsoup4,
   buildPythonPackage,
   fetchFromGitHub,
-
-  # build-system
   hatchling,
-
-  # dependencies
-  lxml,
   lxml-html-clean,
-  beautifulsoup4,
-
-  # tests
+  lxml,
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "html-sanitizer";
   version = "2.7";
   pyproject = true;
@@ -23,7 +17,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "matthiask";
     repo = "html-sanitizer";
-    tag = version;
+    tag = finalAttrs.version;
     hash = "sha256-F+af1cyHAKc7FhTBHxc+LHhE46rE0rm23ONIqFIZolo=";
   };
 
@@ -50,8 +44,8 @@ buildPythonPackage rec {
   meta = {
     description = "Allowlist-based and very opinionated HTML sanitizer";
     homepage = "https://github.com/matthiask/html-sanitizer";
-    changelog = "https://github.com/matthiask/html-sanitizer/blob/${version}/CHANGELOG.rst";
+    changelog = "https://github.com/matthiask/html-sanitizer/blob/${finalAttrs.version}/CHANGELOG.rst";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ fab ];
   };
-}
+})
