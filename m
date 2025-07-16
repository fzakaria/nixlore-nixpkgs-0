From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/34] bsdSetupHook: move to by-name
Date: Wed, 16 Jul 2025 20:24:50 +0000
Message-ID: <425903.patch.1f0c33db0762@nixpkgs.nixlore.dev>
In-Reply-To: <425903@nixpkgs.nixlore.dev>
References: <425903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425903/commits/1f0c33db0762c6203c392c086d1f503a4ade065b
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bs/bsdSetupHook/hook.sh     | 113 +++++++++++++++++++++++
 pkgs/by-name/bs/bsdSetupHook/package.nix |   1 +
 pkgs/os-specific/bsd/setup-hook.sh       | 113 -----------------------
 pkgs/top-level/all-packages.nix          |   4 -
 4 files changed, 114 insertions(+), 117 deletions(-)
 create mode 100644 pkgs/by-name/bs/bsdSetupHook/hook.sh
 create mode 100644 pkgs/by-name/bs/bsdSetupHook/package.nix
 delete mode 100644 pkgs/os-specific/bsd/setup-hook.sh

diff --git a/pkgs/by-name/bs/bsdSetupHook/hook.sh b/pkgs/by-name/bs/bsdSetupHook/hook.sh
new file mode 100644
index 000000000000..08dfdd4b14b6
--- /dev/null
+++ b/pkgs/by-name/bs/bsdSetupHook/hook.sh
@@ -0,0 +1,113 @@
+# shellcheck shell=bash disable=SC2154,SC2164
+
+# BSD makefiles should be able to detect this
+# but without they end up using gcc on Darwin stdenv
+addMakeFlags() {
+  export setOutputFlags=
+
+  export LIBCRT0=
+  export LIBCRTI=
+  export LIBCRTEND=
+  export LIBCRTBEGIN=
+  export LIBC=
+  export LIBUTIL=
+  export LIBSSL=
+  export LIBCRYPTO=
+  export LIBCRYPT=
+  export LIBCURSES=
+  export LIBTERMINFO=
+  export LIBM=
+  export LIBL=
+
+  export _GCC_CRTBEGIN=
+  export _GCC_CRTBEGINS=
+  export _GCC_CRTEND=
+  export _GCC_CRTENDS=
+  export _GCC_LIBGCCDIR=
+  export _GCC_CRTI=
+  export _GCC_CRTN=
+  export _GCC_CRTDIR=
+
+  # Definitions passed to share/mk/*.mk. Should be pretty simple -
+  # eventually maybe move it to a configure script.
+  export USETOOLS=never
+  export NOCLANGERROR=yes
+  export NOGCCERROR=yes
+  export LEX=flex
+  export MKUNPRIVED=yes
+  export EXTERNAL_TOOLCHAIN=yes
+
+  prependToVar makeFlags "MACHINE=$MACHINE"
+  prependToVar makeFlags "MACHINE_ARCH=$MACHINE_ARCH"
+  prependToVar makeFlags "AR=$AR"
+  prependToVar makeFlags "CC=$CC"
+  prependToVar makeFlags "CPP=$CPP"
+  prependToVar makeFlags "CXX=$CXX"
+  prependToVar makeFlags "LD=$LD"
+  prependToVar makeFlags "STRIP=$STRIP"
+
+  prependToVar makeFlags "BINDIR=${!outputBin}/bin"
+  prependToVar makeFlags "LIBDIR=${!outputLib}/lib"
+  prependToVar makeFlags "SHLIBDIR=${!outputLib}/lib"
+  prependToVar makeFlags "SHAREDIR=${!outputLib}/share"
+  prependToVar makeFlags "INFODIR=${!outputInfo}/share/info"
+  prependToVar makeFlags "DOCDIR=${!outputDoc}/share/doc"
+  prependToVar makeFlags "LOCALEDIR=${!outputLib}/share/locale"
+
+  # Parallel building. Needs the space.
+  prependToVar makeFlags "-j $NIX_BUILD_CORES"
+}
+
+setBSDSourceDir() {
+  sourceRoot=$PWD/$sourceRoot
+  export BSDSRCDIR=$sourceRoot
+  export _SRC_TOP_=$BSDSRCDIR
+  cd "$sourceRoot"
+}
+
+cdBSDPath() {
+  if [ -d "$COMPONENT_PATH" ]
+    then sourceRoot=$sourceRoot/$COMPONENT_PATH
+    cd "$COMPONENT_PATH"
+  fi
+}
+
+includesPhase() {
+  if [ -z "${skipIncludesPhase:-}" ]; then
+    runHook preIncludes
+
+    local flagsArray=()
+    concatTo flagsArray makeFlags makeFlagsArray
+    flagsArray+=(includes)
+
+    echoCmd 'includes flags' "${flagsArray[@]}"
+    make ${makefile:+-f $makefile} "${flagsArray[@]}"
+
+    moveUsrDir
+
+    runHook postIncludes
+  fi
+}
+
+moveUsrDir() {
+  if [ -d "$prefix" ]; then
+    # Remove lingering /usr references
+    if [ -d "$prefix/usr" ]; then
+      # Didn't try using rsync yet because per
+      # https://unix.stackexchange.com/questions/127712/merging-folders-with-mv,
+      # it's not neessarily better.
+      pushd "$prefix/usr"
+      find . -type d -exec mkdir -p "$out/{}" \;
+      find . \( -type f -o -type l \) -exec mv "{}" "$out/{}" \;
+      popd
+    fi
+
+    find "$prefix" -type d -empty -delete
+  fi
+}
+
+postUnpackHooks+=(setBSDSourceDir)
+postPatchHooks+=(cdBSDPath)
+preConfigureHooks+=(addMakeFlags)
+preInstallHooks+=(includesPhase)
+fixupOutputHooks+=(moveUsrDir)
diff --git a/pkgs/by-name/bs/bsdSetupHook/package.nix b/pkgs/by-name/bs/bsdSetupHook/package.nix
new file mode 100644
index 000000000000..403ef33c271c
--- /dev/null
+++ b/pkgs/by-name/bs/bsdSetupHook/package.nix
@@ -0,0 +1 @@
+{ makeSetupHook }: makeSetupHook { name = "bsd-setup-hook"; } ./hook.sh
diff --git a/pkgs/os-specific/bsd/setup-hook.sh b/pkgs/os-specific/bsd/setup-hook.sh
deleted file mode 100644
index 08dfdd4b14b6..000000000000
--- a/pkgs/os-specific/bsd/setup-hook.sh
+++ /dev/null
@@ -1,113 +0,0 @@
-# shellcheck shell=bash disable=SC2154,SC2164
-
-# BSD makefiles should be able to detect this
-# but without they end up using gcc on Darwin stdenv
-addMakeFlags() {
-  export setOutputFlags=
-
-  export LIBCRT0=
-  export LIBCRTI=
-  export LIBCRTEND=
-  export LIBCRTBEGIN=
-  export LIBC=
-  export LIBUTIL=
-  export LIBSSL=
-  export LIBCRYPTO=
-  export LIBCRYPT=
-  export LIBCURSES=
-  export LIBTERMINFO=
-  export LIBM=
-  export LIBL=
-
-  export _GCC_CRTBEGIN=
-  export _GCC_CRTBEGINS=
-  export _GCC_CRTEND=
-  export _GCC_CRTENDS=
-  export _GCC_LIBGCCDIR=
-  export _GCC_CRTI=
-  export _GCC_CRTN=
-  export _GCC_CRTDIR=
-
-  # Definitions passed to share/mk/*.mk. Should be pretty simple -
-  # eventually maybe move it to a configure script.
-  export USETOOLS=never
-  export NOCLANGERROR=yes
-  export NOGCCERROR=yes
-  export LEX=flex
-  export MKUNPRIVED=yes
-  export EXTERNAL_TOOLCHAIN=yes
-
-  prependToVar makeFlags "MACHINE=$MACHINE"
-  prependToVar makeFlags "MACHINE_ARCH=$MACHINE_ARCH"
-  prependToVar makeFlags "AR=$AR"
-  prependToVar makeFlags "CC=$CC"
-  prependToVar makeFlags "CPP=$CPP"
-  prependToVar makeFlags "CXX=$CXX"
-  prependToVar makeFlags "LD=$LD"
-  prependToVar makeFlags "STRIP=$STRIP"
-
-  prependToVar makeFlags "BINDIR=${!outputBin}/bin"
-  prependToVar makeFlags "LIBDIR=${!outputLib}/lib"
-  prependToVar makeFlags "SHLIBDIR=${!outputLib}/lib"
-  prependToVar makeFlags "SHAREDIR=${!outputLib}/share"
-  prependToVar makeFlags "INFODIR=${!outputInfo}/share/info"
-  prependToVar makeFlags "DOCDIR=${!outputDoc}/share/doc"
-  prependToVar makeFlags "LOCALEDIR=${!outputLib}/share/locale"
-
-  # Parallel building. Needs the space.
-  prependToVar makeFlags "-j $NIX_BUILD_CORES"
-}
-
-setBSDSourceDir() {
-  sourceRoot=$PWD/$sourceRoot
-  export BSDSRCDIR=$sourceRoot
-  export _SRC_TOP_=$BSDSRCDIR
-  cd "$sourceRoot"
-}
-
-cdBSDPath() {
-  if [ -d "$COMPONENT_PATH" ]
-    then sourceRoot=$sourceRoot/$COMPONENT_PATH
-    cd "$COMPONENT_PATH"
-  fi
-}
-
-includesPhase() {
-  if [ -z "${skipIncludesPhase:-}" ]; then
-    runHook preIncludes
-
-    local flagsArray=()
-    concatTo flagsArray makeFlags makeFlagsArray
-    flagsArray+=(includes)
-
-    echoCmd 'includes flags' "${flagsArray[@]}"
-    make ${makefile:+-f $makefile} "${flagsArray[@]}"
-
-    moveUsrDir
-
-    runHook postIncludes
-  fi
-}
-
-moveUsrDir() {
-  if [ -d "$prefix" ]; then
-    # Remove lingering /usr references
-    if [ -d "$prefix/usr" ]; then
-      # Didn't try using rsync yet because per
-      # https://unix.stackexchange.com/questions/127712/merging-folders-with-mv,
-      # it's not neessarily better.
-      pushd "$prefix/usr"
-      find . -type d -exec mkdir -p "$out/{}" \;
-      find . \( -type f -o -type l \) -exec mv "{}" "$out/{}" \;
-      popd
-    fi
-
-    find "$prefix" -type d -empty -delete
-  fi
-}
-
-postUnpackHooks+=(setBSDSourceDir)
-postPatchHooks+=(cdBSDPath)
-preConfigureHooks+=(addMakeFlags)
-preInstallHooks+=(includesPhase)
-fixupOutputHooks+=(moveUsrDir)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a530bca7df7..eb6bc59a89f6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16343,10 +16343,6 @@ with pkgs;
 
   fts = if stdenv.hostPlatform.isMusl then musl-fts else null;
 
-  bsdSetupHook = makeSetupHook {
-    name = "bsd-setup-hook";
-  } ../os-specific/bsd/setup-hook.sh;
-
   freebsd = callPackage ../os-specific/bsd/freebsd { };
 
   netbsd = callPackage ../os-specific/bsd/netbsd { };
