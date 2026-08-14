From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] foomatic-db{,-ppds}: fix cross-compile with `coreutils`
Date: Fri, 14 Aug 2026 13:41:01 +0000
Message-ID: <552653.patch.4d17cbc8a17f@nixpkgs.nixlore.dev>
In-Reply-To: <552653@nixpkgs.nixlore.dev>
References: <552653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552653/commits/4d17cbc8a17f136825d86ac78c976a7528691c08
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While stdenv contains `coreutils` as a built-time dependency,
it is not provided as a runtime dependency by default.
When cross-compiling, or with `strictDeps`,
`patchPpdFilesHook` would complain about missing `cat`.
So we add `coretuils` to `buildInputs`.
---
 pkgs/by-name/fo/foomatic-db-ppds/package.nix | 4 +++-
 pkgs/by-name/fo/foomatic-db/package.nix      | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/foomatic-db-ppds/package.nix b/pkgs/by-name/fo/foomatic-db-ppds/package.nix
index 95f0721fe6a6..6426c0e949b9 100644
--- a/pkgs/by-name/fo/foomatic-db-ppds/package.nix
+++ b/pkgs/by-name/fo/foomatic-db-ppds/package.nix
@@ -5,6 +5,7 @@
   buildEnv,
   foomatic-db-engine,
   stdenv,
+  coreutils,
   cups-filters,
   ghostscript,
   netpbm,
@@ -52,6 +53,7 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
+    coreutils
     cups-filters
     ghostscript
     netpbm
@@ -77,7 +79,7 @@ stdenv.mkDerivation {
   # Comments indicate the respective
   # package the command is contained in.
   ppdFileCommands = [
-    "cat"
+    "cat" # coreutils
     "echo" # coreutils
     "foomatic-rip" # cups-filters or foomatic-filters
     "gs" # ghostscript
diff --git a/pkgs/by-name/fo/foomatic-db/package.nix b/pkgs/by-name/fo/foomatic-db/package.nix
index 42b27aec5a86..e8b1f10cdb60 100644
--- a/pkgs/by-name/fo/foomatic-db/package.nix
+++ b/pkgs/by-name/fo/foomatic-db/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  coreutils,
   cups,
   cups-filters,
   ghostscript,
@@ -26,6 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = [
+    coreutils
     cups
     cups-filters
     ghostscript
@@ -75,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
   # Comments indicate the respective
   # package the command is contained in.
   ppdFileCommands = [
-    "cat"
+    "cat" # coreutils
     "date"
     "printf" # coreutils
     "rastertohp" # cups
