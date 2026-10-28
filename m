From: "Mrmaxmeier" <Mrmaxmeier@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqlite: apply fix for racy hang in notify2.test
Date: Wed, 28 Oct 2026 16:41:15 +0000
Message-ID: <580124.patch.bfd838701ab4@nixpkgs.nixlore.dev>
In-Reply-To: <580124@nixpkgs.nixlore.dev>
References: <580124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580124/commits/bfd838701ab4e370a15e184aa6c168ae2b6aea4d
X-GitHub-Login: Mrmaxmeier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Version 3.54's notify2 test is broken and is fixed upstream by c3e0734.

This primarily affects multi-threaded scenarios so the test is flaky.
The failure case has not shown up on Hydra yet, though.
---
 pkgs/development/libraries/sqlite/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 2f26968708c8..c92f93d34e06 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch,
   unzip,
   tcl,
   zlib,
@@ -89,6 +90,16 @@ stdenv.mkDerivation (finalAttrs: {
       url = "https://build.opensuse.org/public/source/openSUSE:Factory/sqlite3/sqlite-3.54.1-CVE-2026-119586-dump-recover-hardening.patch?rev=180";
       hash = "sha256-mzTIhEfZY0U1UPcw+1We4mfxBhwOUoMEd33tr9Q5ZLE=";
     })
+    # Fix concurrency-related hang in notify2.test
+    (fetchpatch {
+      name = "sqlite-test1-hash-mutex.patch";
+      url = "https://github.com/sqlite/sqlite/commit/c3e073420ff9e35ea80c783e3664e32449b5b703.patch";
+      includes = [
+        "src/test1.c"
+        "test/notify2.test"
+      ];
+      hash = "sha256-oHXttbYDq510kaYZEvoxG2zdBRN0lxeO0RvyYwwfhcE=";
+    })
   ];
 
   # capi3c.test is a copy of capi3.test, but upstream only disabled the
