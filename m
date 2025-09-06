From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.playwright-stealth: 1.0.6-unstable-2023-09-11 -> 2.0.0
Date: Sat, 06 Sep 2025 18:17:17 +0000
Message-ID: <440730.patch.74d617f99204@nixpkgs.nixlore.dev>
In-Reply-To: <440730@nixpkgs.nixlore.dev>
References: <440730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440730/commits/74d617f9920475f20b354442aa1c79793435c396
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: move back to pypi due to availability, switch build system to poetry.
---
 .../playwright-stealth/default.nix            | 23 +++++++++----------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/playwright-stealth/default.nix b/pkgs/development/python-modules/playwright-stealth/default.nix
index ac9634c921db..77c90567eca8 100644
--- a/pkgs/development/python-modules/playwright-stealth/default.nix
+++ b/pkgs/development/python-modules/playwright-stealth/default.nix
@@ -1,25 +1,24 @@
 {
-  lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchPypi,
+  lib,
   playwright,
-  setuptools,
+  poetry-core,
 }:
 
-buildPythonPackage {
+buildPythonPackage rec {
   pname = "playwright-stealth";
-  version = "1.0.6-unstable-2023-09-11";
+  version = "2.0.0";
   pyproject = true;
 
-  src = fetchFromGitHub {
-    owner = "AtuboDad";
-    repo = "playwright_stealth";
-    # https://github.com/AtuboDad/playwright_stealth/issues/25
-    rev = "43f7433057906945b1648179304d7dbd8eb10874";
-    hash = "sha256-ZWmuVwjEgrPmfxjvws3TdocW6tyNH++fyRfKQ0oJ6bo=";
+  # Changes haven't been pushed to Github or Gitlab; pypi is the only source
+  src = fetchPypi {
+    inherit version;
+    pname = "playwright_stealth";
+    hash = "sha256-T0TUFtQiZomJWk0c+0Do0TchbAyXEOqPhLri2/EYb8U=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ poetry-core ];
 
   dependencies = [ playwright ];
 
