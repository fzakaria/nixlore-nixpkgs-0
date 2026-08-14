From: "Yarny0" <41838844+Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] foomatic-db*: enable `__structuredAttrs`
Date: Fri, 14 Aug 2026 13:41:04 +0000
Message-ID: <552653.patch.bd69b9f65208@nixpkgs.nixlore.dev>
In-Reply-To: <552653@nixpkgs.nixlore.dev>
References: <552653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552653/commits/bd69b9f65208031dcc2dd12aae6049673fb646c0
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`patchPpdFilesHook` expects its list of commands
in a space-separated environment variable,
so we have to adapt to it.
---
 pkgs/by-name/fo/foomatic-db-engine/package.nix  | 1 +
 pkgs/by-name/fo/foomatic-db-nonfree/package.nix | 1 +
 pkgs/by-name/fo/foomatic-db-ppds/package.nix    | 3 ++-
 pkgs/by-name/fo/foomatic-db/package.nix         | 3 ++-
 4 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/foomatic-db-engine/package.nix b/pkgs/by-name/fo/foomatic-db-engine/package.nix
index 4663c1da64fa..3367f8c82ed6 100644
--- a/pkgs/by-name/fo/foomatic-db-engine/package.nix
+++ b/pkgs/by-name/fo/foomatic-db-engine/package.nix
@@ -32,6 +32,7 @@ perlPackages.buildPerlPackage rec {
   outputs = [ "out" ];
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   propagatedBuildInputs = [
     perlPackages.Clone
diff --git a/pkgs/by-name/fo/foomatic-db-nonfree/package.nix b/pkgs/by-name/fo/foomatic-db-nonfree/package.nix
index 7a361e2bfa58..712f0ca30cc2 100644
--- a/pkgs/by-name/fo/foomatic-db-nonfree/package.nix
+++ b/pkgs/by-name/fo/foomatic-db-nonfree/package.nix
@@ -21,6 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   nativeBuildInputs = [
     autoconf
diff --git a/pkgs/by-name/fo/foomatic-db-ppds/package.nix b/pkgs/by-name/fo/foomatic-db-ppds/package.nix
index 732344514cae..7d1002da55dd 100644
--- a/pkgs/by-name/fo/foomatic-db-ppds/package.nix
+++ b/pkgs/by-name/fo/foomatic-db-ppds/package.nix
@@ -53,6 +53,7 @@ stdenv.mkDerivation {
   ];
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   buildInputs = [
     coreutils
@@ -80,7 +81,7 @@ stdenv.mkDerivation {
 
   # Comments indicate the respective
   # package the command is contained in.
-  ppdFileCommands = [
+  env.ppdFileCommands = lib.join " " [
     "cat" # coreutils
     "echo" # coreutils
     "foomatic-rip" # cups-filters or foomatic-filters
diff --git a/pkgs/by-name/fo/foomatic-db/package.nix b/pkgs/by-name/fo/foomatic-db/package.nix
index 3b7adca841f5..28fdcdbbe58c 100644
--- a/pkgs/by-name/fo/foomatic-db/package.nix
+++ b/pkgs/by-name/fo/foomatic-db/package.nix
@@ -27,6 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   buildInputs = [
     coreutils
@@ -78,7 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Comments indicate the respective
   # package the command is contained in.
-  ppdFileCommands = [
+  env.ppdFileCommands = lib.join " " [
     "cat" # coreutils
     "date"
     "printf" # coreutils
