From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.eternalegypt: move from async_timeout.timeout() to asyncio.timeout()
Date: Thu, 13 Nov 2025 03:35:20 +0000
Message-ID: <461135.patch.10f79c9dd857@nixpkgs.nixlore.dev>
In-Reply-To: <461135@nixpkgs.nixlore.dev>
References: <461135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461135/commits/10f79c9dd8573853930f32428c9eee858b802130
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/eternalegypt/default.nix   | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/eternalegypt/default.nix b/pkgs/development/python-modules/eternalegypt/default.nix
index e1e103482e62..11624ebade7a 100644
--- a/pkgs/development/python-modules/eternalegypt/default.nix
+++ b/pkgs/development/python-modules/eternalegypt/default.nix
@@ -4,15 +4,14 @@
   attrs,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
+  fetchpatch,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "eternalegypt";
   version = "0.0.16";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.8";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "amelchio";
@@ -21,7 +20,18 @@ buildPythonPackage rec {
     hash = "sha256-ubKepd3yBaoYrIUe5WCt1zd4CjvU7SeftOR+2cBaEf0=";
   };
 
-  propagatedBuildInputs = [
+  patches = [
+    # https://github.com/amelchio/eternalegypt/pull/38
+    (fetchpatch {
+      name = "move-from-async_timeout.timeout-to-asyncio.timeout.patch";
+      url = "https://github.com/amelchio/eternalegypt/commit/f496ae2d38b5d4a3f676310b5bb45c7c34b5262f.patch";
+      hash = "sha256-8AHFEP/2yMeyoSWCxNyG+ARS7T40hkEwJ/rp9S8ouSE=";
+    })
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
     aiohttp
     attrs
   ];
