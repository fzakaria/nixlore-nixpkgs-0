From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.directv: replace async-timeout with asyncio.timeout
Date: Thu, 13 Nov 2025 02:59:01 +0000
Message-ID: <461127.patch.7da7101972f6@nixpkgs.nixlore.dev>
In-Reply-To: <461127@nixpkgs.nixlore.dev>
References: <461127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461127/commits/7da7101972f6de63abfbd19e42fe68af1be6bfd4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/directv/default.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/directv/default.nix b/pkgs/development/python-modules/directv/default.nix
index dfc205beb077..3baaef43be4e 100644
--- a/pkgs/development/python-modules/directv/default.nix
+++ b/pkgs/development/python-modules/directv/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   setuptools,
   aiohttp,
   yarl,
@@ -22,11 +23,14 @@ buildPythonPackage rec {
     hash = "sha256-s4bE8ACFCfpNq+HGEO8fv3VCGPI4OOdR5A7RjY2bTKY=";
   };
 
-  postPatch = ''
-    # TypeError: 'Timeout' object does not support the context manager protocol
-    substituteInPlace directv/directv.py \
-      --replace-fail "with async_timeout.timeout" "async with async_timeout.timeout"
-  '';
+  patches = [
+    # https://github.com/ctalkington/python-directv/pull/365
+    (fetchpatch {
+      name = "replace-async-timeout-with-asyncio.timeout.patch";
+      url = "https://github.com/ctalkington/python-directv/commit/a161454b09e144de15883d25378fbb13069e241b.patch";
+      hash = "sha256-jI+ALoQ0EDUQCSQp90SE+e3sGMWLwojNtLevAbgoScc=";
+    })
+  ];
 
   build-system = [ setuptools ];
 
