From: "John Ericson" <John.Ericson@Obsidian.Systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] openpbs: Use the default Tcl/Tk rather than 8.5
Date: Sun, 23 Aug 2026 01:32:02 +0000
Message-ID: <555574.patch.9ae5806996b5@nixpkgs.nixlore.dev>
In-Reply-To: <555574@nixpkgs.nixlore.dev>
References: <555574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555574/commits/9ae5806996b583071354b8ae7a7348069bd15eec
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nothing here wants that version specifically. `PBS_AC_WITH_TCL` sources
`tclConfig.sh`/`tkConfig.sh` and works from `$TCL_VERSION`,
`$TCL_INCLUDE_SPEC` and `$TCL_LIB_SPEC`, so it takes whatever it is
pointed at -- and it already probes for `Tcl_Size`, which only exists in
8.7 and later, so upstream is looking ahead to Tcl 9 rather than back at
8.5.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/op/openpbs/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/op/openpbs/package.nix b/pkgs/by-name/op/openpbs/package.nix
index 8a40f0213c82..8d5696e2a320 100644
--- a/pkgs/by-name/op/openpbs/package.nix
+++ b/pkgs/by-name/op/openpbs/package.nix
@@ -7,8 +7,8 @@
   libtool,
   gnum4,
   symlinkJoin,
-  tcl-8_5,
-  tk-8_5,
+  tcl,
+  tk,
   swig,
   pkg-config,
   cjson,
@@ -31,9 +31,9 @@ let
   tclWithTk = symlinkJoin {
     name = "tcl-with-tk";
     paths = [
-      tcl-8_5
-      tk-8_5
-      tk-8_5.dev
+      tcl
+      tk
+      tk.dev
     ];
   };
 in
