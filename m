From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.msticpy: 3.0.0 -> 3.0.1
Date: Wed, 08 Jul 2026 20:06:35 +0000
Message-ID: <539704.patch.9fe4774aad9e@nixpkgs.nixlore.dev>
In-Reply-To: <539704@nixpkgs.nixlore.dev>
References: <539704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539704/commits/9fe4774aad9ed6e15ea8a42b13888e63e503c88a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/msticpy/compare/v3.0.0...v3.0.1

Changelog: https://github.com/microsoft/msticpy/releases/tag/v3.0.1
---
 .../python-modules/msticpy/default.nix        | 26 +++++++++++--------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/msticpy/default.nix b/pkgs/development/python-modules/msticpy/default.nix
index 1f1035a660ae..b4908686fadb 100644
--- a/pkgs/development/python-modules/msticpy/default.nix
+++ b/pkgs/development/python-modules/msticpy/default.nix
@@ -1,5 +1,12 @@
 {
   lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
   attrs,
   azure-common,
   azure-core,
@@ -11,12 +18,9 @@
   azure-monitor-query,
   beautifulsoup4,
   bokeh,
-  buildPythonPackage,
-  cache,
   cryptography,
   deprecated,
   dnspython,
-  fetchFromGitHub,
   folium,
   geoip2,
   html5lib,
@@ -26,9 +30,8 @@
   ipywidgets,
   keyring,
   lxml,
-  markdown,
-  msal-extensions,
   msal,
+  msal-extensions,
   msrest,
   msrestazure,
   nest-asyncio,
@@ -40,7 +43,6 @@
   pygments,
   pyjwt,
   pyyaml,
-  setuptools,
   tldextract,
   tqdm,
   typing-extensions,
@@ -49,23 +51,25 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "msticpy";
-  version = "3.0.0";
+  version = "3.0.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "msticpy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aX5Nd0tNuweBp2SqGwe4/Z4LcdJaX3p5LLNQAOdGVGo=";
+    hash = "sha256-utE77oSCAAYKmsyf8ZPep7spUSIoJXBU6NzeLpDIvUs=";
   };
 
+  build-system = [ setuptools ];
+
   pythonRelaxDeps = [
     "azure-kusto-data"
     "bokeh"
+    "nest_asyncio"
+    "pandas"
   ];
-
-  build-system = [ setuptools ];
-
   dependencies = [
     attrs
     azure-common
