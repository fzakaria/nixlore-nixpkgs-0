From: "Bastian Kupka" <bastian.kupka@my-itbk.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ceph: fix broken nix syntax
Date: Fri, 22 May 2026 14:08:20 +0000
Message-ID: <523048.patch.00fe3394adb2@nixpkgs.nixlore.dev>
In-Reply-To: <523048@nixpkgs.nixlore.dev>
References: <523048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523048/commits/00fe3394adb2a0d237bc1405e5c0f8421d6bad97
X-GitHub-Login: bk-debug
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/ceph/src.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ce/ceph/src.nix b/pkgs/by-name/ce/ceph/src.nix
index da49dc1f4ae7..ae95d8150f4a 100644
--- a/pkgs/by-name/ce/ceph/src.nix
+++ b/pkgs/by-name/ce/ceph/src.nix
@@ -4,12 +4,16 @@
   fetchurl,
 }:
 
-applyPatches (final: {
-  pname = "ceph-src";
+let
   version = "20.2.1";
+in
+
+applyPatches {
+  pname = "ceph-src";
+  inherit version;
 
   src = fetchurl {
-    url = "https://download.ceph.com/tarballs/ceph-${final.version}.tar.gz";
+    url = "https://download.ceph.com/tarballs/ceph-${version}.tar.gz";
     hash = "sha256-3neaoBQYOTiLsgHgqdYiuEM5guHE17/DrGEXt2OXJUI=";
   };
 
@@ -27,4 +31,4 @@ applyPatches (final: {
     # See: https://github.com/ceph/ceph/pull/67904
     ./patches/0001-mgr-python-interpreter.patch
   ];
-})
+}
