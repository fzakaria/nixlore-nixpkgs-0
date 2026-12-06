From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyzotero: 1.13.0 -> 1.18.0
Date: Sun, 06 Dec 2026 04:21:30 +0000
Message-ID: <598197.patch.8dc45d44d600@nixpkgs.nixlore.dev>
In-Reply-To: <598197@nixpkgs.nixlore.dev>
References: <598197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598197/commits/8dc45d44d60053e70f791655cc324a3d6617970a
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/pyzotero/default.nix       | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/pyzotero/default.nix b/pkgs/development/python-modules/pyzotero/default.nix
index c9a9dfc2d59a..e43703b4b12c 100644
--- a/pkgs/development/python-modules/pyzotero/default.nix
+++ b/pkgs/development/python-modules/pyzotero/default.nix
@@ -7,13 +7,14 @@
   uv-build,
 
   # dependencies
-  bibtexparser,
+  bibtexparser_2,
   feedparser,
-  httpx,
+  httpx2,
+  pylatexenc,
   whenever,
-  pytest-asyncio,
 
   # tests
+  pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
   python-dateutil,
@@ -22,29 +23,34 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyzotero";
-  version = "1.13.0";
+  version = "1.18.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "urschrei";
     repo = "pyzotero";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5Ew5u6+a+8wv0scyQ4IOcZWCimEQLbe9OuKBIKrPoXc=";
+    hash = "sha256-DIgMPXGLbd6N77gDz033eHJgU6da9cS+esC85bLT1Vc=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.8.14,<0.9.0" "uv-build"
+      --replace-fail "uv_build>=0.8.14,<0.12.0" "uv-build"
   '';
 
+  pythonRelaxDeps = [
+    "httpx2"
+  ];
+
   build-system = [
     uv-build
   ];
 
   dependencies = [
-    bibtexparser
+    bibtexparser_2
     feedparser
-    httpx
+    httpx2
+    pylatexenc
     whenever
   ];
 
