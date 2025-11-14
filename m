From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.samsungtvws: replace async-timeout with asyncio.timeout
Date: Fri, 14 Nov 2025 15:13:42 +0000
Message-ID: <461606.patch.b81fc778edee@nixpkgs.nixlore.dev>
In-Reply-To: <461606@nixpkgs.nixlore.dev>
References: <461606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461606/commits/b81fc778edee4023c60e1e70a2ecb5f5f003fac4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/samsungtvws/default.nix    | 21 +++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/samsungtvws/default.nix b/pkgs/development/python-modules/samsungtvws/default.nix
index 5fa6bff8ccd7..777e3afc0bc7 100644
--- a/pkgs/development/python-modules/samsungtvws/default.nix
+++ b/pkgs/development/python-modules/samsungtvws/default.nix
@@ -2,7 +2,10 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  isPy27,
+  fetchpatch,
+
+  # build system
+  setuptools,
 
   # propagates:
   requests,
@@ -25,8 +28,7 @@
 buildPythonPackage rec {
   pname = "samsungtvws";
   version = "2.7.2";
-  format = "setuptools";
-  disabled = isPy27;
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "xchwarze";
@@ -35,7 +37,18 @@ buildPythonPackage rec {
     hash = "sha256-CU59Kg8kSEE71x6wifCKCaVFdaMftodtkrAOpD+qvWY=";
   };
 
-  propagatedBuildInputs = [
+  patches = [
+    # https://github.com/xchwarze/samsung-tv-ws-api/pull/159
+    (fetchpatch {
+      name = "replace-async-timeout-with-asyncio.timeout.patch";
+      url = "https://github.com/xchwarze/samsung-tv-ws-api/commit/c5b363aababe0e859cf3aa521a658c83c567f876.patch";
+      hash = "sha256-gEtcqmxy2Til0KYLGwCxRThx9fndqdMbYam5WbzDKOo=";
+    })
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
     requests
     websocket-client
   ];
