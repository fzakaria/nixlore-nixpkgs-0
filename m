From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyqwikswitch: replace async-timeout with asyncio.timeout
Date: Thu, 02 Oct 2025 10:53:02 +0000
Message-ID: <447970.patch.96b565dad226@nixpkgs.nixlore.dev>
In-Reply-To: <447970@nixpkgs.nixlore.dev>
References: <447970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447970/commits/96b565dad2262dcc799c3978b3c9f4d87edd26c9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyqwikswitch/default.nix     | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyqwikswitch/default.nix b/pkgs/development/python-modules/pyqwikswitch/default.nix
index b68e11db72d6..f519e7c21275 100644
--- a/pkgs/development/python-modules/pyqwikswitch/default.nix
+++ b/pkgs/development/python-modules/pyqwikswitch/default.nix
@@ -1,22 +1,35 @@
 {
   lib,
   buildPythonPackage,
+  fetchpatch,
   fetchPypi,
   attrs,
   requests,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pyqwikswitch";
   version = "0.94";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-IpyWz+3EMr0I+xULBJJhBgdnQHNPJIM1SqKFLpszhQc=";
   };
 
-  propagatedBuildInputs = [
+  patches = [
+    # https://github.com/kellerza/pyqwikswitch/pull/7
+    (fetchpatch {
+      name = "replace-async-timeout-with-asyncio.timeout.patch";
+      url = "https://github.com/kellerza/pyqwikswitch/commit/7b3f2211962b30bb6beea9a4fe17cd04cdf8e27f.patch";
+      hash = "sha256-sdO5jzIgKdneNY5dTngIzUFtyRg7HBGaZA1BBeAJxu4=";
+    })
+  ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
     attrs
     requests
   ];
