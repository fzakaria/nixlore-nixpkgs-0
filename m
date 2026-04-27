From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.urllib3-future: 2.19.904 -> 2.19.913
Date: Mon, 27 Apr 2026 22:41:57 +0000
Message-ID: <514239.patch.3a31921293e6@nixpkgs.nixlore.dev>
In-Reply-To: <514239@nixpkgs.nixlore.dev>
References: <514239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514239/commits/3a31921293e64084a3503f59e09ebd62dcb81646
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jawah/urllib3.future/compare/2.19.904...2.19.913

Changelog: https://github.com/jawah/urllib3.future/blob/2.19.913/CHANGES.rst
---
 .../python-modules/urllib3-future/default.nix         | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/urllib3-future/default.nix b/pkgs/development/python-modules/urllib3-future/default.nix
index 32341aeaf819..ec46491b574f 100644
--- a/pkgs/development/python-modules/urllib3-future/default.nix
+++ b/pkgs/development/python-modules/urllib3-future/default.nix
@@ -10,6 +10,7 @@
   jh2,
   lib,
   pytest-asyncio,
+  pytest-rerunfailures,
   pytest-timeout,
   pytestCheckHook,
   python-socks,
@@ -24,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "urllib3-future";
-  version = "2.19.904";
+  version = "2.19.913";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jawah";
     repo = "urllib3.future";
     tag = version;
-    hash = "sha256-bYkT78OT665Ea3k4boORlaFiORaryqRXSfxXt0yZLSM=";
+    hash = "sha256-ReoVZb31M1N1oxSFYGd1x1P5/qBx/oFEjaxJEiMwbvM=";
   };
 
   postPatch = ''
@@ -68,6 +69,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     aiofile
     pytest-asyncio
+    pytest-rerunfailures
     pytest-timeout
     pytestCheckHook
     tornado
@@ -80,11 +82,6 @@ buildPythonPackage rec {
     "test/contrib/test_resolver.py::test_url_resolver"
   ];
 
-  disabledTests = [
-    # test hangs
-    "test_proxy_rejection"
-  ];
-
   meta = {
     changelog = "https://github.com/jawah/urllib3.future/blob/${src.tag}/CHANGES.rst";
     description = "Powerful HTTP 1.1, 2, and 3 client with both sync and async interfaces";
