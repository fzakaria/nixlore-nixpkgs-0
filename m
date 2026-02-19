From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gevent: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 21:59:49 +0000
Message-ID: <492264.patch.c0a25ec4f5e3@nixpkgs.nixlore.dev>
In-Reply-To: <492264@nixpkgs.nixlore.dev>
References: <492264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492264/commits/c0a25ec4f5e392554df75c36bd4e716ae5d489a2
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gevent/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/gevent/default.nix b/pkgs/development/python-modules/gevent/default.nix
index 195255e652b7..27ff94c13f8d 100644
--- a/pkgs/development/python-modules/gevent/default.nix
+++ b/pkgs/development/python-modules/gevent/default.nix
@@ -51,7 +51,10 @@ buildPythonPackage rec {
   ]
   ++ lib.optionals (!isPyPy) [ greenlet ];
 
-  env = lib.optionalAttrs stdenv.cc.isGNU {
+  env = {
+    GEVENTSETUP_EMBED = "0";
+  }
+  // lib.optionalAttrs stdenv.cc.isGNU {
     NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
   };
 
@@ -72,8 +75,6 @@ buildPythonPackage rec {
   }
   // lib.filterAttrs (k: v: lib.hasInfix "gevent" k) python.pkgs;
 
-  GEVENTSETUP_EMBED = "0";
-
   meta = {
     description = "Coroutine-based networking library";
     homepage = "http://www.gevent.org/";
