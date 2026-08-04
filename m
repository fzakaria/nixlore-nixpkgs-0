From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.copier: migrate to finalAttrs
Date: Tue, 04 Aug 2026 12:41:30 +0000
Message-ID: <549127.patch.63f36551ee12@nixpkgs.nixlore.dev>
In-Reply-To: <549127@nixpkgs.nixlore.dev>
References: <549127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549127/commits/63f36551ee12f65827025e77c4af8a58d34c978e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/copier/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/copier/default.nix b/pkgs/development/python-modules/copier/default.nix
index 6298ae9fd925..dfa79a8b236e 100644
--- a/pkgs/development/python-modules/copier/default.nix
+++ b/pkgs/development/python-modules/copier/default.nix
@@ -26,7 +26,7 @@
   questionary,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "copier";
   version = "9.17.1";
   pyproject = true;
@@ -34,7 +34,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "copier-org";
     repo = "copier";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     # Conflict on APFS on darwin
     postFetch = ''
       rm $out/tests/demo/doc/ma*ana.txt
@@ -42,7 +42,7 @@ buildPythonPackage rec {
     hash = "sha256-Bv3jXePZwF6fbOcMq1eNPrRZiCXXp0598t6qQJXol1o=";
   };
 
-  env.POETRY_DYNAMIC_VERSIONING_BYPASS = version;
+  env.POETRY_DYNAMIC_VERSIONING_BYPASS = finalAttrs.version;
 
   build-system = [
     hatchling
@@ -77,7 +77,7 @@ buildPythonPackage rec {
   meta = {
     description = "Library and command-line utility for rendering projects templates";
     homepage = "https://copier.readthedocs.io";
-    changelog = "https://github.com/copier-org/copier/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/copier-org/copier/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       greg
@@ -85,4 +85,4 @@ buildPythonPackage rec {
     ];
     mainProgram = "copier";
   };
-}
+})
