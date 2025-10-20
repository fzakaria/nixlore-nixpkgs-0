From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.grpclib: replace async-timeout with asyncio.timeout
Date: Mon, 20 Oct 2025 00:38:13 +0000
Message-ID: <453660.patch.d0c13bcaa127@nixpkgs.nixlore.dev>
In-Reply-To: <453660@nixpkgs.nixlore.dev>
References: <453660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453660/commits/d0c13bcaa12722af2cf90046f09ab2fca2cda675
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grpclib/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grpclib/default.nix b/pkgs/development/python-modules/grpclib/default.nix
index e1c167319a32..e4964bee1541 100644
--- a/pkgs/development/python-modules/grpclib/default.nix
+++ b/pkgs/development/python-modules/grpclib/default.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  async-timeout,
   buildPythonPackage,
   certifi,
   faker,
   fetchFromGitHub,
+  fetchpatch,
   googleapis-common-protos,
   h2,
   multidict,
@@ -28,6 +28,15 @@ buildPythonPackage rec {
     hash = "sha256-Z+DMwGMUxNTQ7ABd4q/FgMHEZ/NCOtst+6QfQJm3jVU=";
   };
 
+  patches = [
+    # https://github.com/vmagamedov/grpclib/pull/209
+    (fetchpatch {
+      name = "replace-async-timeout-with-asyncio-timeout-patch";
+      url = "https://github.com/vmagamedov/grpclib/commit/36b23ce3ca3f1742e39b50f939d13cd08b4f28ac.patch";
+      hash = "sha256-3ztLBOFpTK8CFIp8a6suhWXY5kIBCBRWBX/oAyYU4yI=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [
@@ -38,7 +47,6 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     pytest-asyncio_0
-    async-timeout
     faker
     googleapis-common-protos
     certifi
