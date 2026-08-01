From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Sat, 01 Aug 2026 03:46:41 +0000
Message-ID: <541813.c5149647465@nixpkgs.nixlore.dev>
In-Reply-To: <541813@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#issuecomment-5149647465
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran this and the Navidrome nixosTest passes fine, so I'm unsure what the problem you are referring to is. You said something about overriding the go install, but that is the entire point of the hook. The go install doesn't do anything useful for us, and that is what it does right now as well.

```patch
diff --git a/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix
index c0d13f582d..7c4c413e7c 100644
--- a/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix
+++ b/pkgs/by-name/na/navidrome/plugins/build-go-plugin.nix
@@ -1,8 +1,8 @@
 {
   buildGoModule,
   lib,
-  zip,
   navidrome,
+  navidromePluginInstallHook,
 }:
 lib.extendMkDerivation {
   constructDrv = buildGoModule;
@@ -27,19 +27,18 @@
       __structuredAttrs = true;
 
       nativeBuildInputs = [
-        zip
+        navidromePluginInstallHook
       ];
 
       ldflags = [ "-buildmode=c-shared" ];
 
+      inherit bundleName;
       # Go plugins are built using go install which lands in $GOPATH/bin without
       # .wasm extension
       preInstall = ''
         find "$GOPATH"/bin/ -type f -exec cp \{\} "./plugin.wasm" \;
       '';
 
-      installPhase = builtins.readFile ./hooks/install-phase.sh;
-
       passthru = {
         isNavidromePlugin = true;
       }
diff --git a/pkgs/by-name/na/navidrome/plugins/build-rust-plugin.nix b/pkgs/by-name/na/navidrome/plugins/build-rust-plugin.nix
index eb5b28a466..0cc3b13bdd 100644
--- a/pkgs/by-name/na/navidrome/plugins/build-rust-plugin.nix
+++ b/pkgs/by-name/na/navidrome/plugins/build-rust-plugin.nix
@@ -2,8 +2,8 @@
   rustPlatform,
   lib,
   lld,
-  zip,
   navidrome,
+  navidromePluginInstallHook,
 }:
 lib.extendMkDerivation {
   constructDrv = rustPlatform.buildRustPackage;
@@ -27,10 +27,12 @@
       ...
     }@args:
     {
+      inherit bundleName;
+
       __structuredAttrs = true;
       nativeBuildInputs = [
+        navidromePluginInstallHook
         lld
-        zip
       ];
 
       env = {
@@ -38,8 +40,6 @@
       }
       // env;
 
-      installPhase = builtins.readFile ./hooks/install-phase.sh;
-
       passthru = {
         isNavidromePlugin = true;
       }
diff --git a/pkgs/by-name/na/navidrome/plugins/hooks/install-phase.sh b/pkgs/by-name/na/navidrome/plugins/hooks/install-phase.sh
deleted file mode 100644
index 096adaeb81..0000000000
--- a/pkgs/by-name/na/navidrome/plugins/hooks/install-phase.sh
+++ /dev/null
@@ -1,23 +0,0 @@
-# shellcheck shell=bash disable=SC2154,SC2164
-
-echo "Executing installPhase"
-
-runHook preInstall
-
-mkdir -p "$out"/share
-buildDir="$(mktemp -d)"
-
-find . -type f -name "*.wasm" -exec cp \{\} "$buildDir/plugin.wasm" \;
-
-cp manifest.json "$buildDir"
-
-pushd "$buildDir"
-
-zip --must-match \
-  "$out/share/$pname.ndp" \
-  plugin.wasm \
-  manifest.json
-
-popd
-
-runHook postInstall
diff --git a/pkgs/by-name/na/navidromePluginInstallHook/install-phase.sh b/pkgs/by-name/na/navidromePluginInstallHook/install-phase.sh
new file mode 100644
index 0000000000..fd14ad0375
--- /dev/null
+++ b/pkgs/by-name/na/navidromePluginInstallHook/install-phase.sh
@@ -0,0 +1,32 @@
+# shellcheck shell=bash disable=SC2154,SC2164
+
+naviPluginInstall() {
+  echo "Executing installPhase"
+
+  runHook preInstall
+
+  mkdir -p "$out/share"
+  buildDir="$(mktemp -d)"
+
+  find . -type f -name "*.wasm" -exec cp \{\} "$buildDir/plugin.wasm" \;
+
+  cp manifest.json "$buildDir"
+
+  pushd "$buildDir"
+
+  if [[ ! -v bundleName ]]; then
+    echo "Please define 'bundleName' to install the Navidrome plugin"
+    exit 1
+  fi
+
+  zip --must-match \
+    "$out/share/$bundleName.ndp" \
+    plugin.wasm \
+    manifest.json
+
+  popd
+
+  runHook postInstall
+}
+
+installPhase=naviPluginInstall
diff --git a/pkgs/by-name/na/navidromePluginInstallHook/package.nix b/pkgs/by-name/na/navidromePluginInstallHook/package.nix
new file mode 100644
index 0000000000..e8ed3e6cdb
--- /dev/null
+++ b/pkgs/by-name/na/navidromePluginInstallHook/package.nix
@@ -0,0 +1,13 @@
+{
+  makeSetupHook,
+  zip,
+}:
+makeSetupHook {
+  name = "navidrome-plugin-install-hook";
+
+  __structuredAttrs = true;
+
+  propagatedBuildInputs = [
+    zip
+  ];
+} ./install-phase.sh

```
