From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] python3Packages.matrix-nio: pin to pytest 9.1
Date: Sat, 21 Nov 2026 22:09:13 +0000
Message-ID: <591501.patch.1d4b9c17fcaf@nixpkgs.nixlore.dev>
In-Reply-To: <591501@nixpkgs.nixlore.dev>
References: <591501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591501/commits/1d4b9c17fcaf95e082b83c9b3e2e67959e4626d1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/matrix-nio/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/matrix-nio/default.nix b/pkgs/development/python-modules/matrix-nio/default.nix
index 3676d59ed49c..dc82628c5621 100644
--- a/pkgs/development/python-modules/matrix-nio/default.nix
+++ b/pkgs/development/python-modules/matrix-nio/default.nix
@@ -31,7 +31,7 @@
   pytest-aiohttp,
   pytest-asyncio_0,
   pytest-benchmark,
-  pytestCheckHook,
+  pytest9_1CheckHook,
 
   # passthru tests
   nixosTests,
@@ -94,9 +94,12 @@ buildPythonPackage rec {
     hpack
     hyperframe
     hypothesis
-    (pytest-aiohttp.override { pytest-asyncio = pytest-asyncio_0; })
+    (pytest-aiohttp.override {
+      pytest-asyncio = pytest-asyncio_0;
+      pytestCheckHook = pytest9_1CheckHook;
+    })
     pytest-benchmark
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   pytestFlags = [ "--benchmark-disable" ];
