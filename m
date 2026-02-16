From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] postgresql_17: 17.7 -> 17.8
Date: Mon, 16 Feb 2026 12:12:52 +0000
Message-ID: <491013.patch.8f96a6928cee@nixpkgs.nixlore.dev>
In-Reply-To: <491013@nixpkgs.nixlore.dev>
References: <491013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491013/commits/8f96a6928cee3aa8c12bdbce23b9f99c47145121
X-GitHub-Login: Goldmensch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release Notes:
https://github.com/postgres/postgres/blob/REL_17_STABLE/doc/src/sgml/release-17.sgml

Security: CVE-2026-2003, CVE-2026-2004, CVE-2026-2005, CVE-2026-2006,
CVE-2026-2007

(cherry picked from commit bc365bea1c1e908eb11200479ffcc054cb594791)
---
 pkgs/servers/sql/postgresql/17.nix      |  7 ++++---
 pkgs/servers/sql/postgresql/generic.nix | 10 +---------
 2 files changed, 5 insertions(+), 12 deletions(-)

diff --git a/pkgs/servers/sql/postgresql/17.nix b/pkgs/servers/sql/postgresql/17.nix
index 4ec01810d5bd..1c5f4dc98948 100644
--- a/pkgs/servers/sql/postgresql/17.nix
+++ b/pkgs/servers/sql/postgresql/17.nix
@@ -1,7 +1,8 @@
 import ./generic.nix {
-  version = "17.7";
-  rev = "refs/tags/REL_17_7";
-  hash = "sha256-W+505LAeiO5ln7wBhxZLv/p3GxiJp8MFfCGVDyvHREg=";
+  version = "17.8";
+  # rev = "refs/tags/REL_17_8";
+  rev = "6af885119b52a2a6229959670ba3ae5e36bf9806";
+  hash = "sha256-4lV1/xRmMsc5rgY3RB6WMigTXHgHjh9bmR6nzL82Rs4=";
   muslPatches = {
     dont-use-locale-a = {
       url = "https://git.alpinelinux.org/aports/plain/main/postgresql17/dont-use-locale-a-on-musl.patch?id=d69ead2c87230118ae7f72cef7d761e761e1f37e";
diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index ea3b321eaefb..9ca31bbb34ee 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -87,7 +87,7 @@ let
         # Building with JIT in pkgsStatic fails like this:
         #   fatal error: 'stdio.h' file not found
         && !stdenv.hostPlatform.isStatic,
-      llvmPackages_20,
+      llvmPackages,
       nukeReferences,
       overrideCC,
 
@@ -163,14 +163,6 @@ let
 
       dlSuffix = if olderThan "16" then ".so" else stdenv.hostPlatform.extensions.sharedLibrary;
 
-      # Pin LLVM 20 until upstream has fully resolved:
-      # https://www.postgresql.org/message-id/flat/d25e6e4a-d1b4-84d3-2f8a-6c45b975f53d%40applied-asynchrony.com
-      # Currently still a problem on aarch64.
-      # TODO: Remove with next minor releases
-      llvmPackages = lib.warnIf (
-        version == "17.8"
-      ) "PostgreSQL: Is the pin for LLVM 20 still needed?" llvmPackages_20;
-
       stdenv' =
         if !stdenv.cc.isClang then
           overrideCC llvmPackages.stdenv (
