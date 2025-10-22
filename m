From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] bat-extras: also test nushell
Date: Wed, 22 Oct 2025 12:54:58 +0000
Message-ID: <454542.patch.78f92255c2cf@nixpkgs.nixlore.dev>
In-Reply-To: <454542@nixpkgs.nixlore.dev>
References: <454542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454542/commits/78f92255c2cf46f5bb1cac0c3823530096310759
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/bat-extras/buildBatExtrasPkg.nix     |  2 ++
 .../tools/misc/bat-extras/modules/batpipe.nix |  7 +++++++
 pkgs/tools/misc/bat-extras/modules/core.nix   |  2 ++
 .../batpipe-skip-detection-tests.patch        | 20 +++++++++++++++++++
 4 files changed, 31 insertions(+)
 create mode 100644 pkgs/tools/misc/bat-extras/patches/batpipe-skip-detection-tests.patch

diff --git a/pkgs/tools/misc/bat-extras/buildBatExtrasPkg.nix b/pkgs/tools/misc/bat-extras/buildBatExtrasPkg.nix
index 34a526ff9e26..e4aaeedbd12b 100644
--- a/pkgs/tools/misc/bat-extras/buildBatExtrasPkg.nix
+++ b/pkgs/tools/misc/bat-extras/buildBatExtrasPkg.nix
@@ -8,6 +8,7 @@
   fish,
   getconf,
   makeWrapper,
+  nushell,
   zsh,
 }:
 let
@@ -49,6 +50,7 @@ stdenv.mkDerivation (
       bat
       bash
       fish
+      nushell
       zsh
     ]
     ++ (lib.optionals stdenv.hostPlatform.isDarwin [ getconf ]);
diff --git a/pkgs/tools/misc/bat-extras/modules/batpipe.nix b/pkgs/tools/misc/bat-extras/modules/batpipe.nix
index 1f1a0352094f..c8c9a754923d 100644
--- a/pkgs/tools/misc/bat-extras/modules/batpipe.nix
+++ b/pkgs/tools/misc/bat-extras/modules/batpipe.nix
@@ -1,4 +1,6 @@
 {
+  lib,
+  stdenv,
   buildBatExtrasPkg,
   less,
   procps,
@@ -9,8 +11,13 @@ buildBatExtrasPkg {
     less
     procps
   ];
+
   patches = [
     ../patches/batpipe-skip-outdated-test.patch
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    ../patches/batpipe-skip-detection-tests.patch
   ];
+
   meta.description = "Less (and soon bat) preprocessor for viewing more types of files in the terminal";
 }
diff --git a/pkgs/tools/misc/bat-extras/modules/core.nix b/pkgs/tools/misc/bat-extras/modules/core.nix
index b7469055f903..f145b666d21d 100644
--- a/pkgs/tools/misc/bat-extras/modules/core.nix
+++ b/pkgs/tools/misc/bat-extras/modules/core.nix
@@ -7,6 +7,7 @@
   fish,
   getconf,
   nix-update-script,
+  nushell,
   zsh,
 }:
 stdenv.mkDerivation {
@@ -41,6 +42,7 @@ stdenv.mkDerivation {
   nativeCheckInputs = [
     bash
     fish
+    nushell
     zsh
   ]
   ++ (lib.optionals stdenv.hostPlatform.isDarwin [ getconf ]);
diff --git a/pkgs/tools/misc/bat-extras/patches/batpipe-skip-detection-tests.patch b/pkgs/tools/misc/bat-extras/patches/batpipe-skip-detection-tests.patch
new file mode 100644
index 000000000000..b051545647a8
--- /dev/null
+++ b/pkgs/tools/misc/bat-extras/patches/batpipe-skip-detection-tests.patch
@@ -0,0 +1,20 @@
+diff --git a/test/suite/batpipe.sh b/test/suite/batpipe.sh
+index e834f6e..da87411 100644
+--- a/test/suite/batpipe.sh
++++ b/test/suite/batpipe.sh
+@@ -12,6 +12,7 @@ test:detected_bash_shell() {
+ 
+ test:detected_fish_shell() {
+ 	description "Test it can detect a fish shell."
++	skip "This test fails in the Nix sandbox"
+ 
+ 	# Note: We don't use bash's `-c` option when testing with a fake fish shell.
+ 	# Bash `-c` will automatically exec() into the last process, which loses the
+@@ -28,6 +29,7 @@ test:detected_fish_shell() {
+ 
+ test:detected_nu_shell() {
+ 	description "Test it can detect a nushell shell."
++	skip "This test fails in the Nix sandbox"
+ 
+ 	# Note: We don't use bash's `-c` option when testing with a fake nu shell.
+ 	# Bash `-c` will automatically exec() into the last process, which loses the
