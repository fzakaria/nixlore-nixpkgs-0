From: "Samuel Martineau" <samuel.martineau@uwaterloo.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] janet: prototype setup hooks and bundles
Date: Fri, 10 Jul 2026 05:01:14 +0000
Message-ID: <540208.patch.396e717498a5@nixpkgs.nixlore.dev>
In-Reply-To: <540208@nixpkgs.nixlore.dev>
References: <540208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540208/commits/396e717498a5e40cad7fcdb18ce5d2ffa2c9454c
X-GitHub-Login: Samuel-Martineau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/interpreters/janet/bundle.nix | 34 ++++++++
 .../interpreters/janet/default.nix            | 78 ++----------------
 .../janet/hooks/bundle-install-hook.sh        | 38 +++++++++
 .../janet/hooks/bundle-shim-jpm-hook.sh       | 20 +++++
 .../interpreters/janet/hooks/default.nix      | 14 ++++
 pkgs/development/interpreters/janet/janet.nix | 80 +++++++++++++++++++
 .../interpreters/janet/setup-hook.sh          | 15 ++++
 pkgs/development/interpreters/janet/spork.nix | 23 ++++++
 pkgs/top-level/all-packages.nix               |  8 +-
 9 files changed, 236 insertions(+), 74 deletions(-)
 create mode 100644 pkgs/development/interpreters/janet/bundle.nix
 create mode 100644 pkgs/development/interpreters/janet/hooks/bundle-install-hook.sh
 create mode 100644 pkgs/development/interpreters/janet/hooks/bundle-shim-jpm-hook.sh
 create mode 100644 pkgs/development/interpreters/janet/hooks/default.nix
 create mode 100644 pkgs/development/interpreters/janet/janet.nix
 create mode 100644 pkgs/development/interpreters/janet/setup-hook.sh
 create mode 100644 pkgs/development/interpreters/janet/spork.nix

diff --git a/pkgs/development/interpreters/janet/bundle.nix b/pkgs/development/interpreters/janet/bundle.nix
new file mode 100644
index 000000000000..044f1e55c292
--- /dev/null
+++ b/pkgs/development/interpreters/janet/bundle.nix
@@ -0,0 +1,34 @@
+{
+  stdenv,
+  lib,
+  janet,
+  janetHooks,
+}:
+lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
+
+  extendDrvArgs =
+    finalAttrs:
+    {
+      shimJPM ? false,
+
+      nativeBuildInputs ? [ ],
+      buildInputs ? [ ],
+
+      ...
+    }@attrs:
+    {
+      buildInputs = buildInputs ++ [ janet ];
+      nativeBuildInputs =
+        nativeBuildInputs
+        ++ [
+          janet
+          janetHooks.bundleInstallHook
+        ]
+        ++ lib.optionals shimJPM [ janetHooks.bundleShimJpmHook ];
+
+      meta = (attrs.meta or { }) // {
+        broken = stdenv.hostPlatform != stdenv.buildPlatform;
+      };
+    };
+}
diff --git a/pkgs/development/interpreters/janet/default.nix b/pkgs/development/interpreters/janet/default.nix
index 7426b92f3151..c050848b92af 100644
--- a/pkgs/development/interpreters/janet/default.nix
+++ b/pkgs/development/interpreters/janet/default.nix
@@ -1,78 +1,14 @@
 {
   lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  nix-update-script,
-  pkgsBuildBuild,
-  runCommand,
+  newScope,
 }:
+lib.makeScope newScope (self: {
+  janet = self.callPackage ./janet.nix { };
 
-stdenv.mkDerivation (finalAttrs: {
-  pname = "janet";
-  version = "1.41.2";
+  janetHooks = self.callPackage ./hooks { };
 
-  src = fetchFromGitHub {
-    owner = "janet-lang";
-    repo = "janet";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-sNRhcGG8JysmPHHXeRkYCt7qA75U6flptUEWWun+rDs=";
-  };
+  buildJanetBundle = self.callPackage ./bundle.nix { };
 
-  postPatch = ''
-    substituteInPlace janet.1 \
-      --replace /usr/local/ $out/
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    # error: Socket is not connected
-    substituteInPlace meson.build \
-      --replace "'test/suite-ev.janet'," ""
-  '';
-
-  depsBuildBuild = [ pkgsBuildBuild.stdenv.cc ];
-  nativeBuildInputs = [
-    meson
-    ninja
-  ];
-
-  mesonBuildType = "release";
-  mesonFlags = [ "-Dgit_hash=release" ];
-
-  doCheck = true;
-
-  doInstallCheck = true;
-
-  installCheckPhase = ''
-    $out/bin/janet -e '(+ 1 2 3)'
-  '';
-
-  passthru = {
-    tests.run =
-      runCommand "janet-test-run"
-        {
-          nativeBuildInputs = [ finalAttrs.finalPackage ];
-        }
-        ''
-          echo "(+ 1 2 3)" | janet | tail -n 1 > arithmeticTest.txt;
-          diff -U3 --color=auto <(cat arithmeticTest.txt) <(echo "6");
-
-          echo "(print \"Hello, World!\")" | janet | tail -n 2 > ioTest.txt;
-          diff -U3 --color=auto <(cat ioTest.txt) <(echo -e "Hello, World!\nnil");
-
-          touch $out;
-        '';
-    updateScript = nix-update-script { };
-  };
-
-  meta = {
-    description = "Janet programming language";
-    mainProgram = "janet";
-    homepage = "https://janet-lang.org/";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      peterhoeg
-    ];
-    platforms = lib.platforms.all;
-  };
+  jpm = self.callPackage ./jpm.nix { };
+  spork = self.callPackage ./spork.nix { };
 })
diff --git a/pkgs/development/interpreters/janet/hooks/bundle-install-hook.sh b/pkgs/development/interpreters/janet/hooks/bundle-install-hook.sh
new file mode 100644
index 000000000000..e9186fa6c0b5
--- /dev/null
+++ b/pkgs/development/interpreters/janet/hooks/bundle-install-hook.sh
@@ -0,0 +1,38 @@
+# shellcheck shell=bash
+
+janetBundleInstallHook() {
+    echo "Executing janetBundleInstallHook"
+
+    runHook preInstall
+
+    target=$out/lib/janet
+
+    # Janet expects the last element in JANET_PATH to be the *syspath*
+    # But we want to preserve the original ordering, so the old syspath needs to be moved to the front
+    if [[ -z "${JANET_PATH-}" ]]; then
+        export JANET_PATH=$target
+    elif [[ "$JANET_PATH" == *:* ]]; then
+        export JANET_PATH="${JANET_PATH##*:}:${JANET_PATH%:*}:$target"
+    else
+        export JANET_PATH="$JANET_PATH:$target"
+    fi
+
+    mkdir -p $target
+    janet --install .
+
+    if [ -d "$target/bin" ]; then
+        ln -s $target/bin $out
+    fi
+
+    if [ -d "$target/man" ]; then
+        ln -s $target/man $out
+    fi
+
+    runHook postInstall
+
+    echo "Finished janetBundleInstallHook"
+}
+
+if [ -z "${installPhase-}" ]; then
+    installPhase=janetBundleInstallHook
+fi
diff --git a/pkgs/development/interpreters/janet/hooks/bundle-shim-jpm-hook.sh b/pkgs/development/interpreters/janet/hooks/bundle-shim-jpm-hook.sh
new file mode 100644
index 000000000000..3ec8526a82c4
--- /dev/null
+++ b/pkgs/development/interpreters/janet/hooks/bundle-shim-jpm-hook.sh
@@ -0,0 +1,20 @@
+# shellcheck shell=bash
+
+janetBundleShimJpmHook() {
+    echo "Executing janetBundleShimJpmHook"
+
+    mkdir bundle
+
+    cat << EOF > bundle/info.jdn
+{:name "$pname"}
+EOF
+
+    cat << EOF > bundle/init.janet
+(use @@spork@/lib/janet/spork/declare-cc)
+(dofile "project.janet" :env (jpm-shim-env))
+EOF
+
+    echo "Finished janetBundleShimJpmHook"
+}
+
+postPatchHooks+=(janetBundleShimJpmHook)
diff --git a/pkgs/development/interpreters/janet/hooks/default.nix b/pkgs/development/interpreters/janet/hooks/default.nix
new file mode 100644
index 000000000000..1059e6a251c8
--- /dev/null
+++ b/pkgs/development/interpreters/janet/hooks/default.nix
@@ -0,0 +1,14 @@
+{
+  makeSetupHook,
+  spork,
+}:
+{
+  bundleShimJpmHook = makeSetupHook {
+    name = "janet-bundle-shim-jpm-hook";
+    substitutions = { inherit spork; };
+  } ./bundle-shim-jpm-hook.sh;
+
+  bundleInstallHook = makeSetupHook {
+    name = "janet-bundle-install-hook";
+  } ./bundle-install-hook.sh;
+}
diff --git a/pkgs/development/interpreters/janet/janet.nix b/pkgs/development/interpreters/janet/janet.nix
new file mode 100644
index 000000000000..1f30a21ac892
--- /dev/null
+++ b/pkgs/development/interpreters/janet/janet.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  nix-update-script,
+  pkgsBuildBuild,
+  runCommand,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "janet";
+  version = "1.41.2";
+
+  src = fetchFromGitHub {
+    owner = "janet-lang";
+    repo = "janet";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-sNRhcGG8JysmPHHXeRkYCt7qA75U6flptUEWWun+rDs=";
+  };
+
+  postPatch = ''
+    substituteInPlace janet.1 \
+      --replace /usr/local/ $out/
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # error: Socket is not connected
+    substituteInPlace meson.build \
+      --replace "'test/suite-ev.janet'," ""
+  '';
+
+  depsBuildBuild = [ pkgsBuildBuild.stdenv.cc ];
+  nativeBuildInputs = [
+    meson
+    ninja
+  ];
+
+  mesonBuildType = "release";
+  mesonFlags = [ "-Dgit_hash=release" ];
+
+  doCheck = true;
+
+  doInstallCheck = true;
+
+  installCheckPhase = ''
+    $out/bin/janet -e '(+ 1 2 3)'
+  '';
+
+  passthru = {
+    tests.run =
+      runCommand "janet-test-run"
+        {
+          nativeBuildInputs = [ finalAttrs.finalPackage ];
+        }
+        ''
+          echo "(+ 1 2 3)" | janet | tail -n 1 > arithmeticTest.txt;
+          diff -U3 --color=auto <(cat arithmeticTest.txt) <(echo "6");
+
+          echo "(print \"Hello, World!\")" | janet | tail -n 2 > ioTest.txt;
+          diff -U3 --color=auto <(cat ioTest.txt) <(echo -e "Hello, World!\nnil");
+
+          touch $out;
+        '';
+    updateScript = nix-update-script { };
+  };
+
+  setupHook = ./setup-hook.sh;
+
+  meta = {
+    description = "Janet programming language";
+    mainProgram = "janet";
+    homepage = "https://janet-lang.org/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      peterhoeg
+    ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/development/interpreters/janet/setup-hook.sh b/pkgs/development/interpreters/janet/setup-hook.sh
new file mode 100644
index 000000000000..1e5e848ca7fe
--- /dev/null
+++ b/pkgs/development/interpreters/janet/setup-hook.sh
@@ -0,0 +1,15 @@
+addJanetBundlePath() {
+    # Janet expects the last element in JANET_PATH to be the *syspath*
+
+    export JANET_PATH="${JANET_PATH:-@out@/lib/janet}"
+
+    if [[ -d "$1/lib/janet" && "${JANET_PATH:+:${JANET_PATH}:}" != *":$1/lib/janet:"* ]]; then
+        if [[ "$JANET_PATH" == *:* ]]; then
+            export JANET_PATH="${JANET_PATH%:*}:$1/lib/janet:${JANET_PATH##*:}"
+        else
+            export JANET_PATH="$1/lib/janet:$JANET_PATH"
+        fi
+    fi
+}
+
+addEnvHooks "$targetOffset" addJanetBundlePath
diff --git a/pkgs/development/interpreters/janet/spork.nix b/pkgs/development/interpreters/janet/spork.nix
new file mode 100644
index 000000000000..9678e012e732
--- /dev/null
+++ b/pkgs/development/interpreters/janet/spork.nix
@@ -0,0 +1,23 @@
+{
+  fetchFromGitHub,
+  buildJanetBundle,
+  lib,
+}:
+buildJanetBundle (finalAttrs: {
+  pname = "spork";
+  version = "1.2.0";
+
+  src = fetchFromGitHub {
+    owner = "janet-lang";
+    repo = "spork";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-aAM9USwh3ZifupHVPqu/aFyaLrTGlYnzV/88RDkpLjE=";
+  };
+
+  meta = {
+    description = "Various Janet utility modules - the official \"Contrib\" library.";
+    homepage = "https://github.com/janet-lang/spork";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index da82c5e594b8..c1ca943d4f50 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4460,9 +4460,11 @@ with pkgs;
 
   jacinda = haskell.lib.compose.justStaticExecutables haskellPackages.jacinda;
 
-  janet = callPackage ../development/interpreters/janet { };
-
-  jpm = callPackage ../development/interpreters/janet/jpm.nix { };
+  janetPackages = recurseIntoAttrs (callPackage ../development/interpreters/janet { });
+  inherit (janetPackages)
+    janet
+    jpm
+    ;
 
   lambda-lisp-blc = lambda-lisp;
 
