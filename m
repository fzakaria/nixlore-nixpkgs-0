From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] bat-extras: minor improvements
Date: Wed, 22 Oct 2025 12:54:56 +0000
Message-ID: <454542.patch.428deb18ab93@nixpkgs.nixlore.dev>
In-Reply-To: <454542@nixpkgs.nixlore.dev>
References: <454542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454542/commits/428deb18ab93507bf685ab4a07788afc83103c94
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/bat-extras/buildBatExtrasPkg.nix     | 12 +++++++-----
 .../bat-extras/patches/disable-theme-tests.patch     |  8 ++++----
 2 files changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/tools/misc/bat-extras/buildBatExtrasPkg.nix b/pkgs/tools/misc/bat-extras/buildBatExtrasPkg.nix
index 7c7d36d397d0..34a526ff9e26 100644
--- a/pkgs/tools/misc/bat-extras/buildBatExtrasPkg.nix
+++ b/pkgs/tools/misc/bat-extras/buildBatExtrasPkg.nix
@@ -12,6 +12,7 @@
 }:
 let
   cleanArgs = lib.flip removeAttrs [
+    "name"
     "dependencies"
     "meta"
   ];
@@ -26,6 +27,7 @@ stdenv.mkDerivation (
   finalAttrs:
   cleanArgs args
   // {
+    pname = name;
     inherit (core) version;
 
     src = core;
@@ -35,14 +37,14 @@ stdenv.mkDerivation (
     buildInputs = dependencies;
 
     # Patch shebangs now because our tests rely on them
-    postPatch = ''
+    postPatch = (args.postPatch or "") + ''
       patchShebangs --host bin/${name}
     '';
 
     dontConfigure = true;
-    dontBuild = true; # we've already built
+    dontBuild = true; # we've already built it
 
-    doCheck = true;
+    doCheck = args.doCheck or true;
     nativeCheckInputs = [
       bat
       bash
@@ -52,7 +54,7 @@ stdenv.mkDerivation (
     ++ (lib.optionals stdenv.hostPlatform.isDarwin [ getconf ]);
     checkPhase = ''
       runHook preCheck
-      bash ./test.sh --compiled --suite ${name}
+      bash ./test.sh --compiled --suite ${name} --verbose --snapshot:show
       runHook postCheck
     '';
 
@@ -69,7 +71,7 @@ stdenv.mkDerivation (
       runHook postInstall
     '';
 
-    # We already patched
+    # We have already patched
     dontPatchShebangs = true;
 
     meta = core.meta // { mainProgram = name; } // meta;
diff --git a/pkgs/tools/misc/bat-extras/patches/disable-theme-tests.patch b/pkgs/tools/misc/bat-extras/patches/disable-theme-tests.patch
index 695d350a2a30..31aad00c3028 100644
--- a/pkgs/tools/misc/bat-extras/patches/disable-theme-tests.patch
+++ b/pkgs/tools/misc/bat-extras/patches/disable-theme-tests.patch
@@ -7,7 +7,7 @@ diff --git a/test/suite/batpipe.sh b/test/suite/batpipe.sh
  test:batpipe_term_width() {
  	description "Test support for BATPIPE_TERM_WIDTH"
  	snapshot STDOUT
-+	skip "bat-extras does not support `--theme` flag"
++	skip "bat-extras does not support '--theme' flag"
 
  	export BATPIPE=color
  	export BATPIPE_DEBUG_PARENT_EXECUTABLE=less
@@ -20,7 +20,7 @@ diff --git a/test/suite/batgrep.sh b/test/suite/batgrep.sh
  	description "Snapshot test for colored output."
  	snapshot stdout
  	snapshot stderr
-+	skip "bat-extras does not support `--theme` flag"
++	skip "bat-extras does not support '--theme' flag"
 
  	require_rg
 
@@ -28,7 +28,7 @@ diff --git a/test/suite/batgrep.sh b/test/suite/batgrep.sh
  	description "Should respect the BAT_STYLE variable."
  	snapshot stdout
  	snapshot stderr
-+	skip "bat-extras does not support `--theme` flag"
++	skip "bat-extras does not support '--theme' flag"
 
  	require_rg
 
@@ -36,7 +36,7 @@ diff --git a/test/suite/batgrep.sh b/test/suite/batgrep.sh
  	description "Snapshot test for output without separator"
  	snapshot stdout
  	snapshot stderr
-+	skip "bat-extras does not support `--theme` flag"
++	skip "bat-extras does not support '--theme' flag"
 
  	require_rg
 
