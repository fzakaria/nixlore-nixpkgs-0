From: =?utf-8?q?Niklas_Hamb=C3=BCchen?= <mail@nh2.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] ceph: 20.2.0 -> 20.2.1
Date: Fri, 27 Feb 2026 04:46:01 +0000
Message-ID: <494583.patch.3828d1e9ba63@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583/commits/3828d1e9ba633fbd01fe5b91e215958cdf4833f5
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/ceph/src.nix | 18 ++----------------
 1 file changed, 2 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ce/ceph/src.nix b/pkgs/by-name/ce/ceph/src.nix
index 5f79bc62a7d2..da49dc1f4ae7 100644
--- a/pkgs/by-name/ce/ceph/src.nix
+++ b/pkgs/by-name/ce/ceph/src.nix
@@ -6,11 +6,11 @@
 
 applyPatches (final: {
   pname = "ceph-src";
-  version = "20.2.0";
+  version = "20.2.1";
 
   src = fetchurl {
     url = "https://download.ceph.com/tarballs/ceph-${final.version}.tar.gz";
-    hash = "sha256-jeBk1pgx7zJzOVOfIzx47IJ/o1HEDO2amRbwtBdMZoU=";
+    hash = "sha256-3neaoBQYOTiLsgHgqdYiuEM5guHE17/DrGEXt2OXJUI=";
   };
 
   patches = [
@@ -23,20 +23,6 @@ applyPatches (final: {
       stripLen = 1;
       hash = "sha256-0jn5X4jIdluCufFXWHeO6skMz6XQpliHkC1tPLK6dbk=";
     })
-    # allows ceph-mgr to run on python 3.12
-    # See: https://github.com/ceph/ceph/pull/66794
-    (fetchurl {
-      name = "ceph-upstream-pyo3-workaround.patch";
-      url = "https://github.com/ceph/ceph/pull/66794.diff?full_index=1";
-      hash = "sha256-+OrG9JpMOfZwtzAPJkBrzt+8BGKKiNjQMMpkJSHpGFo=";
-    })
-    # fix prometheus metrics without orchestrator
-    # See: https://github.com/ceph/ceph/pull/65906
-    (fetchurl {
-      name = "ceph-prometheus-fix.diff";
-      url = "https://github.com/ceph/ceph/pull/65906.diff?full_index=1";
-      hash = "sha256-3QEtrsVJYUFvq1eT16v8fsmjpZMqOZ8AAoH+Sv7YyYA=";
-    })
     # fixes issues when python3 is not on the PATH
     # See: https://github.com/ceph/ceph/pull/67904
     ./patches/0001-mgr-python-interpreter.patch
