From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.aiohttp: do not include isa-l in test deps by default
Date: Fri, 10 Jul 2026 20:59:54 +0000
Message-ID: <540502.patch.2891a1020662@nixpkgs.nixlore.dev>
In-Reply-To: <540502@nixpkgs.nixlore.dev>
References: <540502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540502/commits/2891a10206626cb23cb21d7b23e1d13b7f097a15
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiohttp/default.nix          | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp/default.nix b/pkgs/development/python-modules/aiohttp/default.nix
index 0302f0d6ac43..2a37726401d6 100644
--- a/pkgs/development/python-modules/aiohttp/default.nix
+++ b/pkgs/development/python-modules/aiohttp/default.nix
@@ -34,7 +34,6 @@
   blockbuster,
   freezegun,
   gunicorn,
-  isal,
   proxy-py,
   pytest-codspeed,
   pytest-cov-stub,
@@ -44,6 +43,12 @@
   re-assert,
   trustme,
   zlib-ng,
+
+  # Tests with ISA-L.
+  # Excluded by default to avoided making thousands of python packages dependant on ISA-L.
+  withIsalTests ? false,
+  isal,
+  aiohttp,
 }:
 
 buildPythonPackage rec {
@@ -109,7 +114,6 @@ buildPythonPackage rec {
     blockbuster
     freezegun
     gunicorn
-    isal
     proxy-py
     pytest-codspeed
     pytest-cov-stub
@@ -119,6 +123,9 @@ buildPythonPackage rec {
     re-assert
     trustme
     zlib-ng
+  ]
+  ++ lib.optionals withIsalTests [
+    isal
   ];
 
   disabledTests = [
@@ -159,6 +166,12 @@ buildPythonPackage rec {
     export TMPDIR="/tmp"
   '';
 
+  passthru.tests = {
+    with-isal = aiohttp.override {
+      withIsalTests = true;
+    };
+  };
+
   meta = {
     changelog = "https://docs.aiohttp.org/en/${src.tag}/changes.html";
     description = "Asynchronous HTTP Client/Server for Python and asyncio";
