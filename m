From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.unsloth: 2026.11.2 -> 2026.11.4
Date: Sun, 15 Nov 2026 12:43:24 +0000
Message-ID: <588584.patch.181fda5de74d@nixpkgs.nixlore.dev>
In-Reply-To: <588584@nixpkgs.nixlore.dev>
References: <588584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588584/commits/181fda5de74da345f89b65f0917db3f6dd500082
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/unslothai/unsloth/compare/v0.1.915-beta...v0.1.917-beta

Changelog: https://github.com/unslothai/unsloth/releases/tag/v0.1.917-beta

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/unsloth/default.nix            | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/unsloth/default.nix b/pkgs/development/python-modules/unsloth/default.nix
index 036584a96759..c60c373d5820 100644
--- a/pkgs/development/python-modules/unsloth/default.nix
+++ b/pkgs/development/python-modules/unsloth/default.nix
@@ -38,7 +38,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "unsloth";
-  version = "2026.11.2";
+  version = "2026.11.4";
   pyproject = true;
 
   # Upstream no longer publishes sdists on PyPI.
@@ -46,8 +46,8 @@ buildPythonPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "unslothai";
     repo = "unsloth";
-    tag = "v0.1.915-beta";
-    hash = "sha256-LUkTs09WKZY4agfGqim4O5ZDCyimJ9HgjEnufyArg4I=";
+    tag = "v0.1.917-beta";
+    hash = "sha256-QyXxumYqUygXOP6PmEsucOUulp40a4yVBmkBCcCHk0I=";
   };
 
   postPatch = ''
@@ -60,6 +60,15 @@ buildPythonPackage (finalAttrs: {
   + ''
     grep -qF '__version__ = "${finalAttrs.version}"' unsloth/_version.py
   ''
+  # torchvision 0.30 is not released yet, but 0.29 (ABI-stable) works with torch 2.15.
+  # Without this, unsloth infers torchvision>=0.30 and refuses to import.
+  + ''
+    substituteInPlace unsloth/import_fixes.py \
+      --replace-fail \
+        "        (2, 9): (0, 24)," \
+        "        (2, 15): (0, 29),
+            (2, 9): (0, 24),"
+  ''
   # The AGPL-licensed CLI and Studio need a separately built web frontend and
   # are not part of the packaged Python library.
   + ''
