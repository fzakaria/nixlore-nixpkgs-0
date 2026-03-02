From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sqlite: fix cygwin build
Date: Mon, 02 Mar 2026 15:18:54 +0000
Message-ID: <495867.patch.a16338006d27@nixpkgs.nixlore.dev>
In-Reply-To: <495867@nixpkgs.nixlore.dev>
References: <495867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495867/commits/a16338006d27f426757406f649342381a5723790
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/sqlite/default.nix     |  2 ++
 .../libraries/sqlite/fix-target-exeext.patch      | 15 +++++++++++++++
 2 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/libraries/sqlite/fix-target-exeext.patch

diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 9c6d4d86828d..7e01170afeb0 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -66,6 +66,8 @@ stdenv.mkDerivation rec {
     ncurses
   ];
 
+  patches = lib.optional (stdenv.hostPlatform.extensions.executable != "") ./fix-target-exeext.patch;
+
   # required for aarch64 but applied for all arches for simplicity
   preConfigure = ''
     patchShebangs configure
diff --git a/pkgs/development/libraries/sqlite/fix-target-exeext.patch b/pkgs/development/libraries/sqlite/fix-target-exeext.patch
new file mode 100644
index 000000000000..a922afa6e850
--- /dev/null
+++ b/pkgs/development/libraries/sqlite/fix-target-exeext.patch
@@ -0,0 +1,15 @@
+diff --git a/autosetup/sqlite-config.tcl b/autosetup/sqlite-config.tcl
+index 384275f..c30b052 100644
+--- a/autosetup/sqlite-config.tcl
++++ b/autosetup/sqlite-config.tcl
+@@ -1994,8 +1994,8 @@ proc sqlite-check-tcl {} {
+     proj-assert {"" ne $tclExecPrefix}
+     msg-result "AFTER4"
+     set tryThese [list \
+-                    $tclExecPrefix/bin/tclsh[get-define TCL_VERSION] \
+-                    $tclExecPrefix/bin/tclsh ]
++                    $tclExecPrefix/bin/tclsh[get-define TCL_VERSION][get-define TARGET_EXEEXT] \
++                    $tclExecPrefix/bin/tclsh[get-define TARGET_EXEEXT] ]
+     foreach trySh $tryThese {
+       if {[file-isexec $trySh]} {
+         set with_tclsh $trySh
