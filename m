From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nicegui: 3.8.0 -> 3.12.1
Date: Thu, 04 Jun 2026 13:06:50 +0000
Message-ID: <527966.patch.6bf85891ebc8@nixpkgs.nixlore.dev>
In-Reply-To: <527966@nixpkgs.nixlore.dev>
References: <527966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527966/commits/6bf85891ebc8464c4d6af7bad285db17dfd9b59f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/zauberzeug/nicegui/releases/tag/v3.12.1
(cherry picked from commit a6dec248ad212df426cbc1b3a6294179743e2607)
---
 .../python-modules/nicegui/default.nix            | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nicegui/default.nix b/pkgs/development/python-modules/nicegui/default.nix
index 0fb6736f00b7..8cfd2af16cd3 100644
--- a/pkgs/development/python-modules/nicegui/default.nix
+++ b/pkgs/development/python-modules/nicegui/default.nix
@@ -12,6 +12,8 @@
   itsdangerous,
   jinja2,
   libsass,
+  lxml-html-clean,
+  lxml,
   markdown2,
   matplotlib,
   orjson,
@@ -26,12 +28,14 @@
   pytest-asyncio,
   pytest-selenium,
   pytestCheckHook,
+  python-dotenv,
   python-multipart,
   python-socketio,
   pywebview,
   redis,
   requests,
   setuptools,
+  tinycss2,
   typing-extensions,
   urllib3,
   uvicorn,
@@ -43,18 +47,21 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nicegui";
-  version = "3.8.0";
+  version = "3.12.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zauberzeug";
     repo = "nicegui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YSt4BoJZZwncPewk46VNHq0RR5sUpW0j055ryPYAdn4=";
+    hash = "sha256-pm8jUDdpRvPDVwHXHGwuqPogpE/HMS19uJ5beWch7TE=";
   };
 
   pythonRelaxDeps = [
+    "idna"
+    "lxml"
     "orjson"
+    "python-multipart"
     "requests"
   ];
 
@@ -74,12 +81,16 @@ buildPythonPackage (finalAttrs: {
     ifaddr
     itsdangerous
     jinja2
+    lxml
+    lxml-html-clean
     markdown2
     orjson
     pygments
+    python-dotenv
     python-multipart
     python-socketio
     requests
+    tinycss2
     typing-extensions
     urllib3
     uvicorn
