From: "Artemis Tosini" <artemis.tosini@obsidian.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freebsd.filterSource: remove rsync
Date: Thu, 01 Oct 2026 20:05:20 +0000
Message-ID: <569157.patch.ac744d8bfbca@nixpkgs.nixlore.dev>
In-Reply-To: <569157@nixpkgs.nixlore.dev>
References: <569157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569157/commits/ac744d8bfbca0ee684ab7f126584170940de22e0
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It keeps adding new dependencies, which cause circular dependencies in
the FreeBSD stdenv. Everything necessary is doable with basic tools.
---
 .../bsd/freebsd/pkgs/filterSource.nix         | 31 +++++--------------
 1 file changed, 7 insertions(+), 24 deletions(-)

diff --git a/pkgs/os-specific/bsd/freebsd/pkgs/filterSource.nix b/pkgs/os-specific/bsd/freebsd/pkgs/filterSource.nix
index a5220d11a2fa..434fe3bebc45 100644
--- a/pkgs/os-specific/bsd/freebsd/pkgs/filterSource.nix
+++ b/pkgs/os-specific/bsd/freebsd/pkgs/filterSource.nix
@@ -1,8 +1,6 @@
 {
   lib,
-  pkgsBuildBuild,
   runCommand,
-  writeText,
   source,
 }:
 
@@ -14,26 +12,11 @@
 
 let
   sortedPaths = lib.naturalSort ([ path ] ++ extraPaths);
-  filterText = writeText "${pname}-src-include" (
-    lib.concatMapStringsSep "\n" (path: "/${path}") sortedPaths
-  );
 in
-runCommand "${pname}-filtered-src"
-  {
-    nativeBuildInputs = [
-      (
-        (pkgsBuildBuild.rsync.override {
-          enableZstd = false;
-          enableXXHash = false;
-          enableOpenSSL = false;
-          enableLZ4 = false;
-        }).overrideAttrs
-          {
-            doCheck = false;
-          }
-      )
-    ];
-  }
-  ''
-    rsync -a -r --files-from=${filterText} ${source}/ $out
-  ''
+runCommand "${pname}-filtered-src" { } (
+  lib.concatMapStringsSep "\n" (path: ''
+    mkdir -p "$(dirname "$out/${path}")"
+    cp --archive --no-target-directory "${source}/${path}" "$out/${path}"
+    chmod --recursive u+rwX "$out/${path}"
+  '') sortedPaths
+)
