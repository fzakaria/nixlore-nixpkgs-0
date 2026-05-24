From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] darwin.system_cmds: 1039 -> 1042.100.6.0.1
Date: Sun, 24 May 2026 18:36:29 +0000
Message-ID: <523715.patch.d005ee677519@nixpkgs.nixlore.dev>
In-Reply-To: <523715@nixpkgs.nixlore.dev>
References: <523715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523715/commits/d005ee677519ee4eed7e734234049dccd414a9ee
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/apple-oss-distributions/system_cmds/compare/system_cmds-1039...system_cmds-1042.100.6.0.1
(cherry picked from commit 7a1aca160150d04be12b8b00ba56aa1b21914888)
---
 pkgs/os-specific/darwin/by-name/sy/system_cmds/package.nix | 5 +++--
 pkgs/os-specific/darwin/sourceRelease/versions.json        | 4 ++--
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/darwin/by-name/sy/system_cmds/package.nix b/pkgs/os-specific/darwin/by-name/sy/system_cmds/package.nix
index 1fdb00d9a735..8a780069d52d 100644
--- a/pkgs/os-specific/darwin/by-name/sy/system_cmds/package.nix
+++ b/pkgs/os-specific/darwin/by-name/sy/system_cmds/package.nix
@@ -18,7 +18,7 @@ let
 
   libplatform = sourceRelease "libplatform";
 
-  xnu = sourceRelease "xnu";
+  xnu = sourceRelease "xnu"; # Can’t use xnuHeaders because adv_cmds is a transitive dependency of xnuHeaders.
 
   privateHeaders = stdenvNoCC.mkDerivation {
     name = "system_cmds-deps-private-headers";
@@ -71,10 +71,11 @@ let
       install -D -t "$out/include/sys" \
         '${xnu}/bsd/sys/csr.h' \
         '${xnu}/bsd/sys/event_private.h' \
-        '${xnu}/bsd/sys/pgo.h' \
         '${xnu}/bsd/sys/kdebug_private.h' \
         '${xnu}/bsd/sys/kern_memorystatus.h' \
+        '${xnu}/bsd/sys/pgo.h' \
         '${xnu}/bsd/sys/proc_info_private.h' \
+        '${xnu}/bsd/sys/proc_private.h' \
         '${xnu}/bsd/sys/reason.h' \
         '${xnu}/bsd/sys/resource.h' \
         '${xnu}/bsd/sys/resource_private.h' \
diff --git a/pkgs/os-specific/darwin/sourceRelease/versions.json b/pkgs/os-specific/darwin/sourceRelease/versions.json
index bc50c75fe4e1..dca0e584e990 100644
--- a/pkgs/os-specific/darwin/sourceRelease/versions.json
+++ b/pkgs/os-specific/darwin/sourceRelease/versions.json
@@ -264,8 +264,8 @@
     "version": "329"
   },
   "system_cmds": {
-    "hash": "sha256-OYLCu2pPe10apZEK5kgINcEvxRFFPYquPzcRNkvtJKI=",
-    "version": "1039"
+    "hash": "sha256-zG5N06b1/X6bCPWFME10w8XoLqwGKvrAmNihLy0cxl4=",
+    "version": "1042.100.6.0.1"
   },
   "text_cmds": {
     "hash": "sha256-SDH74Pwy/kPiApisuUFBrDVQ7swCsinMK7zkpm82rnw=",
