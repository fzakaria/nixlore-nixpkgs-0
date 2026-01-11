From: "Ryne Everett" <ryneeverett@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bugwarrior: 2.0.0 -> 2.1.0
Date: Sun, 11 Jan 2026 03:23:44 +0000
Message-ID: <478912.patch.02226cc72a4f@nixpkgs.nixlore.dev>
In-Reply-To: <478912@nixpkgs.nixlore.dev>
References: <478912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478912/commits/02226cc72a4ff443933e0a4b975206dbfceb79b4
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/bugwarrior/default.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/bugwarrior/default.nix b/pkgs/development/python-modules/bugwarrior/default.nix
index 93ad071decff..d056ec299b1f 100644
--- a/pkgs/development/python-modules/bugwarrior/default.nix
+++ b/pkgs/development/python-modules/bugwarrior/default.nix
@@ -8,12 +8,10 @@
   setuptools,
   click,
   dogpile-cache,
-  importlib-metadata,
   jinja2,
   lockfile,
   pydantic,
   python-dateutil,
-  pytz,
   requests,
   taskw,
   debianbts,
@@ -27,6 +25,7 @@
   docutils,
   pytest-subtests,
   responses,
+  ruff,
   sphinx,
   sphinx-click,
   sphinx-inline-tabs,
@@ -34,14 +33,14 @@
 
 buildPythonPackage rec {
   pname = "bugwarrior";
-  version = "2.0.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "GothenburgBitFactory";
     repo = "bugwarrior";
     tag = version;
-    hash = "sha256-VuHTrkxLZmQOxyig2krVU9UZDDbLY08MfB9si08lh3E=";
+    hash = "sha256-Px0yOIdXalIJdXMmjMnpl74aaUzaptS8Esy21NMZH98=";
   };
 
   build-system = [ setuptools ];
@@ -49,17 +48,14 @@ buildPythonPackage rec {
   dependencies = [
     click
     dogpile-cache
-    importlib-metadata
     jinja2
     lockfile
     pydantic
     python-dateutil
-    pytz
     requests
     taskw
   ]
   ++ pydantic.optional-dependencies.email;
-  pythonRemoveDeps = [ "tomli" ];
 
   optional-dependencies = {
     bts = [ debianbts ];
@@ -81,6 +77,7 @@ buildPythonPackage rec {
     docutils
     pytest-subtests
     responses
+    ruff
     sphinx
     sphinx-click
     sphinx-inline-tabs
