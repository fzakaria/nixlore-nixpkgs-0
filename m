From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minizip: install missing `ints.h` header
Date: Fri, 27 Feb 2026 10:32:59 +0000
Message-ID: <494673.patch.fe32b458febe@nixpkgs.nixlore.dev>
In-Reply-To: <494673@nixpkgs.nixlore.dev>
References: <494673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494673/commits/fe32b458febedc0daed371de0c7baaa936a6b6ab
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the `gtwebengine` fails to buil as:

    /nix/store/...-minizip-1.3.2/include/minizip/ioapi.h:74:10: fatal error: ints.h: No such file or directory
       74 | #include "ints.h"
          |          ^~~~~~~~

(cherry picked from commit 373ddfd70dcd2933ba3385c3a173f228381ee5f5)
---
 pkgs/by-name/mi/minizip/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/mi/minizip/package.nix b/pkgs/by-name/mi/minizip/package.nix
index 3a0984591619..e2e1757f03d4 100644
--- a/pkgs/by-name/mi/minizip/package.nix
+++ b/pkgs/by-name/mi/minizip/package.nix
@@ -3,12 +3,23 @@
   stdenv,
   zlib,
   autoreconfHook,
+  fetchpatch,
 }:
 
 stdenv.mkDerivation {
   pname = "minizip";
   inherit (zlib) src version;
 
+  patches = [
+    # install missing header for qtwebengine:
+    #   https://github.com/madler/zlib/pull/1178
+    (fetchpatch {
+      name = "add-int.h.patch";
+      url = "https://github.com/madler/zlib/commit/cb14dc9ade3759352417a300e6c2ed73268f1d97.patch";
+      hash = "sha256-eX06nYLRPqpkbBAOso1ynGDYs9dcRAI14cG89qXuUzo=";
+    })
+  ];
+
   patchFlags = [ "-p3" ];
 
   nativeBuildInputs = [ autoreconfHook ];
