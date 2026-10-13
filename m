From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.urllib3-future: update optional-dependencies
Date: Tue, 13 Oct 2026 16:59:37 +0000
Message-ID: <573688.patch.c4c14109b68f@nixpkgs.nixlore.dev>
In-Reply-To: <573688@nixpkgs.nixlore.dev>
References: <573688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573688/commits/c4c14109b68fad61ac590f2ce62f2b9a2c38bdad
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/urllib3-future/default.nix          | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/urllib3-future/default.nix b/pkgs/development/python-modules/urllib3-future/default.nix
index 186232836732..d5adb13762e8 100644
--- a/pkgs/development/python-modules/urllib3-future/default.nix
+++ b/pkgs/development/python-modules/urllib3-future/default.nix
@@ -19,6 +19,7 @@
   stdenv,
   tornado,
   trustme,
+  websockets,
   wsproto,
   zstandard,
 }:
@@ -55,9 +56,18 @@ buildPythonPackage (finalAttrs: {
   optional-dependencies = {
     brotli = [ (if isPyPy then brotlicffi else brotli) ];
     qh3 = [ qh3 ];
+    # FIXME package rtls
+    # rtls = lib.optionals (!isPyPy) [ rtls ];
     secure = [ ];
     socks = [ python-socks ];
+    # FIXME package utls
+    # utls = lib.optionals (!isPyPy) [
+    #   brotli
+    #   utls
+    #   zstandard
+    # ];
     ws = [ wsproto ];
+    ws-fast = [ websockets ];
     zstd = lib.optionals (pythonOlder "3.14") [ zstandard ];
   };
 
