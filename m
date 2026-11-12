From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libretro.mame2016: fix loading games
Date: Thu, 12 Nov 2026 12:23:43 +0000
Message-ID: <587165.patch.5c04843ce3e3@nixpkgs.nixlore.dev>
In-Reply-To: <587165@nixpkgs.nixlore.dev>
References: <587165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587165/commits/5c04843ce3e3ba770e0a1b4889ba4b7919dd3ec1
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MAME 0.174 relies on make_unique_clear zeroing memory before placement
new to initialize members such as rom_load_manager's error counters.
GCC treats that memset as a dead store and removes it, so loading any
game failed with "Required files are missing, the machine cannot be
run." and an empty list of missing files, followed by a segfault.
Build with -fno-lifetime-dse to keep the memset.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/li/libretroPackages/cores/mame2016.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/mame2016.nix b/pkgs/by-name/li/libretroPackages/cores/mame2016.nix
index b236d8af43a6..9be510084a21 100644
--- a/pkgs/by-name/li/libretroPackages/cores/mame2016.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/mame2016.nix
@@ -29,8 +29,16 @@ mkLibretroCore {
   env = {
     # Build failures when this is set to a bigger number
     NIX_BUILD_CORES = 8;
-    # Fix build errors in GCC 13
-    NIX_CFLAGS_COMPILE = "-Wno-error -fpermissive";
+    NIX_CFLAGS_COMPILE = toString [
+      # Fix build errors in GCC 13
+      "-Wno-error"
+      "-fpermissive"
+      # make_unique_clear zeroes memory before placement new, which GCC
+      # otherwise optimizes away, leaving e.g. rom_load_manager's error count
+      # uninitialized so that loading any game fails with "Required files are
+      # missing"
+      "-fno-lifetime-dse"
+    ];
   };
 
   meta = {
