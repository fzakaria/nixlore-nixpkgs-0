From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] muon: 0.5.0 -> 0.7.0
Date: Mon, 05 Oct 2026 14:24:30 +0000
Message-ID: <570533.patch.17d6ad8374e7@nixpkgs.nixlore.dev>
In-Reply-To: <570533@nixpkgs.nixlore.dev>
References: <570533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570533/commits/17d6ad8374e7a400b6f46213b9a03423ee361766
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/muon/darwin-clang.patch       | 15 ---------
 pkgs/by-name/mu/muon/package.nix              | 32 +++++++++++++------
 ...restrict-ar-solaris-to-sunos-systems.patch | 23 +++++++++++++
 3 files changed, 46 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/by-name/mu/muon/darwin-clang.patch
 create mode 100644 pkgs/by-name/mu/muon/restrict-ar-solaris-to-sunos-systems.patch

diff --git a/pkgs/by-name/mu/muon/darwin-clang.patch b/pkgs/by-name/mu/muon/darwin-clang.patch
deleted file mode 100644
index 170e7864c630..000000000000
--- a/pkgs/by-name/mu/muon/darwin-clang.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/src/functions/kernel/dependency.c b/src/functions/kernel/dependency.c
-index fbfc86f6..46f9be9d 100644
---- a/src/functions/kernel/dependency.c
-+++ b/src/functions/kernel/dependency.c
-@@ -377,10 +377,6 @@ get_dependency_extraframework(struct workspace *wk, struct dep_lookup_ctx *ctx,
- 	}
- 
- 	struct obj_compiler *comp = get_obj_compiler(wk, compiler);
--	if (comp->type[toolchain_component_compiler] != compiler_apple_clang) {
--		L("skipping extraframework dependency lookup: compiler type is not apple clang");
--		return true;
--	}
- 
- 	if (!comp->fwdirs) {
- 		obj cmd;
diff --git a/pkgs/by-name/mu/muon/package.nix b/pkgs/by-name/mu/muon/package.nix
index f20d61af19b8..2e3bf83b0682 100644
--- a/pkgs/by-name/mu/muon/package.nix
+++ b/pkgs/by-name/mu/muon/package.nix
@@ -26,7 +26,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "muon" + lib.optionalString embedSamurai "-embedded-samurai";
-  version = "0.5.0";
+  version = "0.7.0";
 
   srcs = builtins.attrValues (lib.filterAttrs (_: v: v.use or true) finalAttrs.passthru.srcsAttrs);
 
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     done
   '';
 
-  patches = [ ./darwin-clang.patch ];
+  patches = [ ./restrict-ar-solaris-to-sunos-systems.patch ];
 
   postPatch = ''
     find subprojects -name "*.py" -exec chmod +x {} \;
@@ -80,9 +80,20 @@ stdenv.mkDerivation (finalAttrs: {
       "subprojects/meson-tests/native/8 external program shebang parsing/script.int.in" \
         --replace-fail "/usr/bin/env" "${coreutils}/bin/env"
 
+    # don't run test depending on git
     substituteInPlace \
       "subprojects/meson-tests/meson.build" \
         --replace-fail "['common/66 vcstag', {'python': true}]," ""
+
+    # don't attempt to run setuid/setgid
+    substituteInPlace \
+      "subprojects/meson-tests/common/12 data/meson.build" \
+      "subprojects/meson-tests/common/190 install_mode/meson.build" \
+        --replace-fail "'rwxr-sr-x'" "'rwxr--r-x'"
+    substituteInPlace \
+      "subprojects/meson-tests/common/190 install_mode/meson.build" \
+        --replace-fail "'rw-rwSr--'" "'rw-rw-r--'" \
+        --replace-fail "'rw---Sr--'" "'rw----r--'"
   '';
 
   enableParallelBuilding = true;
@@ -110,6 +121,9 @@ stdenv.mkDerivation (finalAttrs: {
         (muonEnable "samurai" embedSamurai)
         (muonEnable "tracy" false)
         (muonEnable "website" false)
+        # native_backtrace requires _GNU_SOURCE
+        (muonEnable "native_backtrace" stdenv.targetPlatform.isGnu)
+        (muonOption "c_args" (lib.optionalString stdenv.targetPlatform.isGnu "-D_GNU_SOURCE"))
       ];
       cmdlineForSamu = "-j$NIX_BUILD_CORES";
     in
@@ -123,8 +137,8 @@ stdenv.mkDerivation (finalAttrs: {
       runHook postBuild
     '';
 
-  # tests only pass when samurai is embedded
-  doCheck = embedSamurai && runTests;
+  # tests only pass when samurai is embedded, and rely on mixed dynamic/static builds
+  doCheck = embedSamurai && !stdenv.hostPlatform.isStatic && runTests;
 
   nativeCheckInputs = [
     # "common/220 fs module"
@@ -161,22 +175,22 @@ stdenv.mkDerivation (finalAttrs: {
       owner = "~lattis";
       repo = "muon";
       tag = finalAttrs.version;
-      hash = "sha256-bWEYWUD+GK8R3yVnDTnzFWmm4KAuVPI+1yMfCXWcG/A=";
+      hash = "sha256-OJvduSTJSSVWMynDP2DnMMqEirQjsvTIGXNYatGHdd4=";
     };
     meson-docs = fetchFromGitHub {
       name = "meson-docs";
       repo = "meson-docs";
       owner = "muon-build";
-      rev = "1017b3413601044fb41ad04977445e68a80e8181";
-      hash = "sha256-aFpyJFIqybLNKhm/kyfCjYylj7DE6muI1+OUh4Cq4WY=";
+      rev = "589bc119dfc06bb678fb1688488e508ec51a87b8";
+      hash = "sha256-5Pq5KB+aLL3IUrhBX/LZl5lT8ghyk1MTxRlq8OlKSBw=";
       passthru.use = buildDocs;
     };
     meson-tests = fetchFromGitHub {
       name = "meson-tests";
       repo = "meson-tests";
       owner = "muon-build";
-      rev = "db92588773a24f67cda2f331b945825ca3a63fa7";
-      hash = "sha256-z4Fc1lr/m2MwIwhXJwoFWpzeNg+udzMxuw5Q/zVvpSM=";
+      rev = "38483b8cf5eb4f6e9df7a78d786ec111e0d6eb5d";
+      hash = "sha256-zBr1tytfLVi4VKEtNJZ46+zDPviQOwLAaI8SPHIyb0A=";
       passthru.use = finalAttrs.finalPackage.doCheck;
     };
   };
diff --git a/pkgs/by-name/mu/muon/restrict-ar-solaris-to-sunos-systems.patch b/pkgs/by-name/mu/muon/restrict-ar-solaris-to-sunos-systems.patch
new file mode 100644
index 000000000000..639948f047e5
--- /dev/null
+++ b/pkgs/by-name/mu/muon/restrict-ar-solaris-to-sunos-systems.patch
@@ -0,0 +1,23 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: winston <hey@winston.sh>
+Date: Wed, 7 Oct 2026 10:16:00 +0200
+Subject: [PATCH] restrict ar-solaris to sunos systems
+
+---
+ src/script/runtime/toolchains.meson | 3 +++
+ 1 file changed, 3 insertions(+)
+
+diff --git a/src/script/runtime/toolchains.meson b/src/script/runtime/toolchains.meson
+index 97682251..77ea39cb 100644
+--- a/src/script/runtime/toolchains.meson
++++ b/src/script/runtime/toolchains.meson
+@@ -71,6 +71,9 @@ toolchain.register_archiver(
+ toolchain.register_archiver(
+     'ar-solaris',
+     exe: 'ar',
++    detect: func(_ str) -> int
++        return build_machine.system() == 'sunos' ? 100 : 0
++    endfunc,
+     handlers: {
+         'version': ['-V'],
+         'base': ['-csr'],
