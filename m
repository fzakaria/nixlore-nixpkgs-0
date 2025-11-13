From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiomodernforms: replace async-timeout with asyncio.timeout
Date: Thu, 13 Nov 2025 03:23:24 +0000
Message-ID: <461133.patch.08b01b477128@nixpkgs.nixlore.dev>
In-Reply-To: <461133@nixpkgs.nixlore.dev>
References: <461133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461133/commits/08b01b4771281dd90917d552adb429457f0191f3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/aiomodernforms/default.nix | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/aiomodernforms/default.nix b/pkgs/development/python-modules/aiomodernforms/default.nix
index 103c2e9fad03..1654ae5a92f3 100644
--- a/pkgs/development/python-modules/aiomodernforms/default.nix
+++ b/pkgs/development/python-modules/aiomodernforms/default.nix
@@ -2,6 +2,8 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
+  setuptools,
   aiohttp,
   backoff,
   yarl,
@@ -13,7 +15,7 @@
 buildPythonPackage rec {
   pname = "aiomodernforms";
   version = "0.1.8";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wonderslug";
@@ -22,13 +24,18 @@ buildPythonPackage rec {
     hash = "sha256-Vx51WBjjNPIfLlwMnAuwHnGNljhnjKkU0tWB9M9rjsw=";
   };
 
-  postPatch = ''
-    substituteInPlace aiomodernforms/modernforms.py --replace-fail \
-      "with async_timeout.timeout(self._request_timeout):" \
-      "async with async_timeout.timeout(self._request_timeout):"
-  '';
+  patches = [
+    # https://github.com/wonderslug/aiomodernforms/pull/274
+    (fetchpatch {
+      name = "replace-async-timeout-with-asyncio.timeout.patch";
+      url = "https://github.com/wonderslug/aiomodernforms/commit/61f1330b2fc244565fd97ae392b9778faa1bab09.patch";
+      hash = "sha256-7sy5/HgPYgVpULgeEu3tFBa2iXIskAqcarf0RndxTpE=";
+    })
+  ];
+
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     aiohttp
     backoff
     yarl
