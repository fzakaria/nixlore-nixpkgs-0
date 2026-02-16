From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: replace `lib.trivial.version` with `lib.trivial.release`
Date: Mon, 16 Feb 2026 08:51:45 +0000
Message-ID: <490976.patch.58c1ec779fc2@nixpkgs.nixlore.dev>
In-Reply-To: <490976@nixpkgs.nixlore.dev>
References: <490976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490976/commits/58c1ec779fc26b1f051692130694b4e6bfc920e7
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/doc-support/package.nix                                   | 2 +-
 pkgs/build-support/dlang/dub-to-nix/default.nix               | 2 +-
 pkgs/build-support/node/fetch-yarn-deps/default.nix           | 4 ++--
 pkgs/by-name/he/hello-cpp/package.nix                         | 2 +-
 pkgs/by-name/xk/xkbvalidate/package.nix                       | 2 +-
 .../tools/package-management/nix-prefetch-scripts/default.nix | 2 +-
 6 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/doc/doc-support/package.nix b/doc/doc-support/package.nix
index 4ea169118542..3cc6daa32863 100644
--- a/doc/doc-support/package.nix
+++ b/doc/doc-support/package.nix
@@ -54,7 +54,7 @@ stdenvNoCC.mkDerivation (
     };
   in
   {
-    inherit (lib.trivial) version;
+    version = lib.trivial.release;
     pname = "nixpkgs-manual";
 
     nativeBuildInputs = [ nixos-render-docs ];
diff --git a/pkgs/build-support/dlang/dub-to-nix/default.nix b/pkgs/build-support/dlang/dub-to-nix/default.nix
index ca947e7f6050..e7672023979f 100644
--- a/pkgs/build-support/dlang/dub-to-nix/default.nix
+++ b/pkgs/build-support/dlang/dub-to-nix/default.nix
@@ -16,7 +16,7 @@ in
 runCommand "dub-to-nix"
   {
     pname = "dub-to-nix";
-    version = lib.trivial.version;
+    version = lib.trivial.release;
     nativeBuildInputs = [ makeWrapper ];
     buildInputs = [ python3 ];
   }
diff --git a/pkgs/build-support/node/fetch-yarn-deps/default.nix b/pkgs/build-support/node/fetch-yarn-deps/default.nix
index e1ae8203cd59..a5395861cb82 100644
--- a/pkgs/build-support/node/fetch-yarn-deps/default.nix
+++ b/pkgs/build-support/node/fetch-yarn-deps/default.nix
@@ -31,7 +31,7 @@ in
 {
   prefetch-yarn-deps = stdenv.mkDerivation {
     pname = "prefetch-yarn-deps";
-    inherit (lib.trivial) version;
+    version = lib.trivial.release;
 
     dontUnpack = true;
     dontBuild = true;
@@ -68,7 +68,7 @@ in
 
   fixup-yarn-lock = stdenv.mkDerivation {
     pname = "fixup-yarn-lock";
-    inherit (lib.trivial) version;
+    version = lib.trivial.release;
 
     dontUnpack = true;
     dontBuild = true;
diff --git a/pkgs/by-name/he/hello-cpp/package.nix b/pkgs/by-name/he/hello-cpp/package.nix
index 0d17f17ad7e5..7e2259fb1aea 100644
--- a/pkgs/by-name/he/hello-cpp/package.nix
+++ b/pkgs/by-name/he/hello-cpp/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation {
   pname = "hello-cpp";
-  version = lib.trivial.version;
+  version = lib.trivial.release;
   src = ./src;
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/by-name/xk/xkbvalidate/package.nix b/pkgs/by-name/xk/xkbvalidate/package.nix
index d22a16f1a226..63f1187d5af7 100644
--- a/pkgs/by-name/xk/xkbvalidate/package.nix
+++ b/pkgs/by-name/xk/xkbvalidate/package.nix
@@ -7,7 +7,7 @@
 runCommandCC "xkbvalidate"
   {
     pname = "xkbvalidate";
-    inherit (lib.trivial) version;
+    version = lib.trivial.release;
 
     buildInputs = [ libxkbcommon ];
     meta = {
diff --git a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
index 123ea0d71b94..498f7d3b7970 100644
--- a/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
+++ b/pkgs/tools/package-management/nix-prefetch-scripts/default.nix
@@ -26,7 +26,7 @@ let
   mkPrefetchScript =
     tool: src: deps:
     stdenv.mkDerivation {
-      inherit (lib.trivial) version;
+      version = lib.trivial.release;
       pname = "nix-prefetch-${tool}";
 
       strictDeps = true;
