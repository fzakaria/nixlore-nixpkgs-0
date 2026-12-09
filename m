From: "Gabe Venberg" <gabevenberg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] janet: add bundle builder and withPackages support
Date: Wed, 09 Dec 2026 23:33:36 +0000
Message-ID: <600092.patch.c430e2469cc1@nixpkgs.nixlore.dev>
In-Reply-To: <600092@nixpkgs.nixlore.dev>
References: <600092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600092/commits/c430e2469cc11b345bb48c79b405a8f8961bd2ef
X-GitHub-Login: gabevenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/janet/package.nix             |  4 ++
 pkgs/by-name/ja/janet/setup-hook.sh           | 13 ++++
 pkgs/development/janet-modules/bundle.nix     | 42 +++++++++++++
 pkgs/development/janet-modules/default.nix    | 59 +++++++++++++++++++
 .../hooks/bundle-install-hook.sh              | 32 ++++++++++
 .../hooks/bundle-shim-jpm-hook.sh             | 22 +++++++
 .../janet-modules/hooks/default.nix           | 14 +++++
 pkgs/top-level/all-packages.nix               |  2 +
 8 files changed, 188 insertions(+)
 create mode 100644 pkgs/by-name/ja/janet/setup-hook.sh
 create mode 100644 pkgs/development/janet-modules/bundle.nix
 create mode 100644 pkgs/development/janet-modules/default.nix
 create mode 100644 pkgs/development/janet-modules/hooks/bundle-install-hook.sh
 create mode 100644 pkgs/development/janet-modules/hooks/bundle-shim-jpm-hook.sh
 create mode 100644 pkgs/development/janet-modules/hooks/default.nix

diff --git a/pkgs/by-name/ja/janet/package.nix b/pkgs/by-name/ja/janet/package.nix
index 7426b92f3151..1b36d93042c9 100644
--- a/pkgs/by-name/ja/janet/package.nix
+++ b/pkgs/by-name/ja/janet/package.nix
@@ -7,6 +7,7 @@
   nix-update-script,
   pkgsBuildBuild,
   runCommand,
+  janetPackages,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -47,7 +48,10 @@ stdenv.mkDerivation (finalAttrs: {
     $out/bin/janet -e '(+ 1 2 3)'
   '';
 
+  setupHook = ./setup-hook.sh;
+
   passthru = {
+    inherit (janetPackages) withPackages;
     tests.run =
       runCommand "janet-test-run"
         {
diff --git a/pkgs/by-name/ja/janet/setup-hook.sh b/pkgs/by-name/ja/janet/setup-hook.sh
new file mode 100644
index 000000000000..fef9880db41e
--- /dev/null
+++ b/pkgs/by-name/ja/janet/setup-hook.sh
@@ -0,0 +1,13 @@
+# shellcheck shell=bash
+
+addJanetBundlePath() {
+  # Janet expects the last element in JANET_PATH to be the syspath, so any
+  # additional package paths must be inserted before it.
+  export JANET_PATH="${JANET_PATH:-@out@/lib/janet}"
+
+  if [[ -d "$1/lib/janet" && "${JANET_PATH:+:${JANET_PATH}:}" != *":$1/lib/janet:"* ]]; then
+    export JANET_PATH="$1/lib/janet:$JANET_PATH"
+  fi
+}
+
+addEnvHooks "$targetOffset" addJanetBundlePath
diff --git a/pkgs/development/janet-modules/bundle.nix b/pkgs/development/janet-modules/bundle.nix
new file mode 100644
index 000000000000..f1bc60ac6a5c
--- /dev/null
+++ b/pkgs/development/janet-modules/bundle.nix
@@ -0,0 +1,42 @@
+{
+  stdenv,
+  lib,
+  janet,
+  janetHooks,
+}:
+lib.extendMkDerivation {
+  constructDrv = stdenv.mkDerivation;
+
+  excludeDrvArgNames = [
+    "shimJPM"
+    "bundleName"
+  ];
+
+  extendDrvArgs =
+    finalAttrs:
+    {
+      shimJPM ? false,
+      bundleName ? attrs.pname,
+      nativeBuildInputs ? [ ],
+      buildInputs ? [ ],
+      ...
+    }@attrs:
+    {
+      buildInputs = buildInputs ++ [ janet ];
+      nativeBuildInputs =
+        nativeBuildInputs
+        ++ [ janetHooks.bundleInstallHook ]
+        ++ lib.optionals shimJPM [ janetHooks.bundleShimJpmHook ];
+
+      doInstallCheck = true;
+      installCheckPhase = ''
+        janet --syspath $out/lib/janet --list | grep -qxF '${bundleName}'
+      '';
+
+      meta =
+        (attrs.meta or { })
+        // lib.optionalAttrs (stdenv.hostPlatform != stdenv.buildPlatform) {
+          broken = true;
+        };
+    };
+}
diff --git a/pkgs/development/janet-modules/default.nix b/pkgs/development/janet-modules/default.nix
new file mode 100644
index 000000000000..5c921513c3a6
--- /dev/null
+++ b/pkgs/development/janet-modules/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  newScope,
+  stdenv,
+  makeWrapper,
+  jpm,
+  janet,
+}:
+
+lib.makeScope newScope (
+  self:
+  let
+    withPackages =
+      packagesFn:
+      let
+        janet = self.janet;
+        packages = lib.toList (packagesFn self);
+        paths = map (p: "${p}/lib/janet") packages ++ [ "${janet}/lib/janet" ];
+        janetPath = lib.concatStringsSep ":" paths;
+      in
+      stdenv.mkDerivation {
+        pname = "${janet.pname}-with-packages";
+        version = janet.version;
+        nativeBuildInputs = [ makeWrapper ];
+        dontUnpack = true;
+        installPhase = ''
+          runHook preInstall
+
+          mkdir -p $out/bin
+          for bin in ${janet}/bin/*; do
+            [ -e "$bin" ] || continue
+            makeWrapper "$bin" "$out/bin/$(basename "$bin")" \
+              --prefix JANET_PATH : "${janetPath}"
+          done
+
+          for pkg in ${lib.escapeShellArgs packages}; do
+            for bin in "$pkg/lib/janet/bin/"*; do
+              [ -e "$bin" ] || continue
+              makeWrapper "$bin" "$out/bin/$(basename "$bin")" \
+                --prefix JANET_PATH : "${janetPath}"
+            done
+          done
+
+          runHook postInstall
+        '';
+        passthru = { inherit packages; };
+        meta = janet.meta // {
+          description = "Janet programming language with additional packages";
+        };
+      };
+  in
+  {
+    inherit janet jpm withPackages;
+
+    janetHooks = self.callPackage ./hooks { };
+
+    buildJanetBundle = self.callPackage ./bundle.nix { };
+  }
+)
diff --git a/pkgs/development/janet-modules/hooks/bundle-install-hook.sh b/pkgs/development/janet-modules/hooks/bundle-install-hook.sh
new file mode 100644
index 000000000000..093f1ead2a6a
--- /dev/null
+++ b/pkgs/development/janet-modules/hooks/bundle-install-hook.sh
@@ -0,0 +1,32 @@
+# shellcheck shell=bash
+
+janetBundleInstallHook() {
+  echo "Executing janetBundleInstallHook"
+
+  runHook preInstall
+
+  target=$out/lib/janet
+
+  # Janet expects the last element in JANET_PATH to be the syspath, and we want
+  # $target to become the new syspath for this install.
+  export JANET_PATH="${JANET_PATH:+$JANET_PATH:}$target"
+
+  mkdir -p "$target"
+  janet --install .
+
+  if [ -d "$target/bin" ]; then
+    ln -s "$target/bin" "$out"
+  fi
+
+  if [ -d "$target/man" ]; then
+    ln -s "$target/man" "$out"
+  fi
+
+  runHook postInstall
+
+  echo "Finished janetBundleInstallHook"
+}
+
+if [ -z "${installPhase-}" ]; then
+  installPhase=janetBundleInstallHook
+fi
diff --git a/pkgs/development/janet-modules/hooks/bundle-shim-jpm-hook.sh b/pkgs/development/janet-modules/hooks/bundle-shim-jpm-hook.sh
new file mode 100644
index 000000000000..d4fa03a2bd40
--- /dev/null
+++ b/pkgs/development/janet-modules/hooks/bundle-shim-jpm-hook.sh
@@ -0,0 +1,22 @@
+# shellcheck shell=bash
+
+janetBundleShimJpmHook() {
+  echo "Executing janetBundleShimJpmHook"
+
+  export JANET_PATH="@spork@/lib/janet${JANET_PATH:+:$JANET_PATH}"
+
+  mkdir -p bundle
+
+  cat << EOF > bundle/info.jdn
+{:name "$pname"}
+EOF
+
+  cat << EOF > bundle/init.janet
+(use spork/declare-cc)
+(dofile "project.janet" :env (jpm-shim-env))
+EOF
+
+  echo "Finished janetBundleShimJpmHook"
+}
+
+postPatchHooks+=(janetBundleShimJpmHook)
diff --git a/pkgs/development/janet-modules/hooks/default.nix b/pkgs/development/janet-modules/hooks/default.nix
new file mode 100644
index 000000000000..1059e6a251c8
--- /dev/null
+++ b/pkgs/development/janet-modules/hooks/default.nix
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
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ed987fa10058..debf3dc98a57 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4021,6 +4021,8 @@ with pkgs;
 
   jacinda = haskell.lib.compose.justStaticExecutables haskellPackages.jacinda;
 
+  janetPackages = recurseIntoAttrs (callPackage ../development/janet-modules { });
+
   lambda-lisp-blc = lambda-lisp;
 
   love = love_11;
