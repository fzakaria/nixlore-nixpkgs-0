From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tcl, tk: Drop leftovers from Tcl/Tk 8.5
Date: Sat, 15 Aug 2026 15:42:42 +0000
Message-ID: <553016.patch.a5258381b285@nixpkgs.nixlore.dev>
In-Reply-To: <553016@nixpkgs.nixlore.dev>
References: <553016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553016/commits/a5258381b28511c09a3d397388d0aac50c5a0b8a
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Both were added for 8.5 alone -- `ac_cv_header_stdc=yes` in `tcl-8_5: fix
build`, and the `-std=gnu17` in `tk-8_5: fix GCC 15 compatibility` -- and
their `versionOlder ... "8.6"` guards became unreachable when 8.5 was
removed.

No rebuild: both guards already evaluated to nothing for 8.6 and 9.0.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/development/interpreters/tcl/generic.nix | 4 ----
 pkgs/development/libraries/tk/generic.nix     | 4 ----
 2 files changed, 8 deletions(-)

diff --git a/pkgs/development/interpreters/tcl/generic.nix b/pkgs/development/interpreters/tcl/generic.nix
index 13ab408ab607..8bf38acc8388 100644
--- a/pkgs/development/interpreters/tcl/generic.nix
+++ b/pkgs/development/interpreters/tcl/generic.nix
@@ -64,10 +64,6 @@ let
         # Don't install tzdata because NixOS already has a more up-to-date copy.
         "--with-tzdata=no"
       ]
-      ++ lib.optionals (lib.versionOlder version "8.6") [
-        # configure check broke due to GCC 14
-        "ac_cv_header_stdc=yes"
-      ]
       ++ lib.optionals (lib.versionAtLeast version "9.0") [
         # By default, tcl libraries get zipped and embedded into libtcl*.so,
         # which gets `zipfs mount`ed at runtime. This is fragile (for example
diff --git a/pkgs/development/libraries/tk/generic.nix b/pkgs/development/libraries/tk/generic.nix
index 8cf2f57cdb1c..dae3651d64be 100644
--- a/pkgs/development/libraries/tk/generic.nix
+++ b/pkgs/development/libraries/tk/generic.nix
@@ -89,10 +89,6 @@ tcl.mkTclDerivation {
 
   inherit tcl;
 
-  env = lib.optionalAttrs (lib.versionOlder tcl.version "8.6") {
-    NIX_CFLAGS_COMPILE = "-std=gnu17";
-  };
-
   passthru = rec {
     inherit (tcl) release version;
     libPrefix = "tk${tcl.release}";
