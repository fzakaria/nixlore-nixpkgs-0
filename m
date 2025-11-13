From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyps4-2ndscreen: replace async-timeout with asyncio.timeout
Date: Thu, 13 Nov 2025 23:53:47 +0000
Message-ID: <461399.patch.e1892218d420@nixpkgs.nixlore.dev>
In-Reply-To: <461399@nixpkgs.nixlore.dev>
References: <461399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461399/commits/e1892218d42017d909a2a8d9e1abad769b31a6f4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyps4-2ndscreen/default.nix       | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyps4-2ndscreen/default.nix b/pkgs/development/python-modules/pyps4-2ndscreen/default.nix
index 36ea2e7e101c..15ac17012048 100644
--- a/pkgs/development/python-modules/pyps4-2ndscreen/default.nix
+++ b/pkgs/development/python-modules/pyps4-2ndscreen/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   pythonOlder,
   setuptools,
   aiohttp,
@@ -18,8 +19,6 @@ buildPythonPackage rec {
   version = "1.3.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.6";
-
   src = fetchFromGitHub {
     owner = "ktnrg45";
     repo = "pyps4-2ndscreen";
@@ -27,6 +26,15 @@ buildPythonPackage rec {
     hash = "sha256-AXU9WJ7kT/0ev1Cn+CYhEieR7IM5VXebxQYWUS8bdds=";
   };
 
+  patches = [
+    # https://github.com/ktnrg45/pyps4-2ndscreen/pull/61
+    (fetchpatch {
+      name = "replace-async-timeout-with-asyncio.timeout.patch";
+      url = "https://github.com/ktnrg45/pyps4-2ndscreen/commit/c3c89f9cce09d91e2b325474d28d7f1b3ccdf0f4.patch";
+      hash = "sha256-igLa+DUvQWUZtrHiq9UXTSG2h7cktElaXbTsxYPEeLM=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
