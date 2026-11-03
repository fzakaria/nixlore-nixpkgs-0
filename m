From: "Alex Harper" <aharper@anduril.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdb: use stdenv.cc's libstdc++ for the safe path when host == target
Date: Tue, 03 Nov 2026 17:54:28 +0000
Message-ID: <582766.patch.b9840c2b6871@nixpkgs.nixlore.dev>
In-Reply-To: <582766@nixpkgs.nixlore.dev>
References: <582766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582766/commits/b9840c2b6871d57d9389cdcc2084b4ea11849384
X-GitHub-Login: aharper967
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7ee98d8bb3d0 switched the default auto-load safe path to
targetPackages.stdenv.cc.cc so that buildPackages.gdb trusts the
target's libstdc++. For a gdb that is itself cross-compiled to run on
its target (e.g. pkgsCross.aarch64-multiplatform.gdb), targetPackages
resolves to a gcc built to run on the target. That pulls an extra,
uncached gcc into the closure, and its libstdc++ is not the one the
system's programs link against, which comes from stdenv.cc.

Use stdenv.cc.cc when host == target. Native gdb and buildPackages.gdb
are unchanged.

Assisted-by: OpenCode (Claude Opus 5.5)
---
 pkgs/by-name/gd/gdb/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gd/gdb/package.nix b/pkgs/by-name/gd/gdb/package.nix
index 9fab3131d76e..4a34b24c4767 100644
--- a/pkgs/by-name/gd/gdb/package.nix
+++ b/pkgs/by-name/gd/gdb/package.nix
@@ -43,8 +43,12 @@
     # $debugdir:$datadir/auto-load are whitelisted by default by GDB
     "$debugdir"
     "$datadir/auto-load"
-    # targetPackages so we get the right libc when cross-compiling and using buildPackages.gdb
-    (lib.getLib targetPackages.stdenv.cc.cc)
+    # The libstdc++ that the debugged programs link against. For buildPackages.gdb that comes
+    # from targetPackages; for a gdb that runs on its target, it is the one stdenv.cc uses.
+    # targetPackages.stdenv.cc.cc there would be an extra gcc built to run on the target.
+    (lib.getLib (
+      if stdenv.hostPlatform == stdenv.targetPlatform then stdenv.cc.cc else targetPackages.stdenv.cc.cc
+    ))
   ],
   writeScript,
   versionCheckHook,
