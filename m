From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] libmemcached: run tests
Date: Sun, 07 Jun 2026 18:10:59 +0000
Message-ID: <529215.patch.4b9eb9aca1bd@nixpkgs.nixlore.dev>
In-Reply-To: <529215@nixpkgs.nixlore.dev>
References: <529215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529215/commits/4b9eb9aca1bd14880cfa93c02195eef04a901936
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libmemcached/package.nix | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/pkgs/by-name/li/libmemcached/package.nix b/pkgs/by-name/li/libmemcached/package.nix
index e28220062207..bb3b5a90e3d2 100644
--- a/pkgs/by-name/li/libmemcached/package.nix
+++ b/pkgs/by-name/li/libmemcached/package.nix
@@ -7,6 +7,8 @@
   flex,
   cyrus_sasl,
   libevent,
+  ctestCheckHook,
+  memcached,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -27,12 +29,25 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.doCheck)
     "-DENABLE_SASL=ON"
   ];
 
   buildInputs = [ libevent ];
   propagatedBuildInputs = [ cyrus_sasl ];
 
+  doCheck = true;
+
+  nativeCheckInputs = [
+    ctestCheckHook
+    memcached
+  ];
+
+  disabledTests = [
+    "bin/memcapable"
+    "memcached_regression_lp583031"
+  ];
+
   meta = {
     homepage = "https://github.com/awesomized/libmemcached";
     changelog = "https://github.com/awesomized/libmemcached/blob/${finalAttrs.src.tag}/ChangeLog-${lib.versions.majorMinor finalAttrs.version}.md";
