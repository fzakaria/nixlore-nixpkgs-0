From: "lactose" <mail@lactose.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oscgoesbrrr: init at 2.1.20
Date: Wed, 18 Mar 2026 21:22:12 +0000
Message-ID: <501153.patch.64da4ae72c12@nixpkgs.nixlore.dev>
In-Reply-To: <501153@nixpkgs.nixlore.dev>
References: <501153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501153/commits/64da4ae72c1200e6e8840ded00ad4b3b3a7ec17f
X-GitHub-Login: juuyokka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../os/oscgoesbrrr/10-hardcode-versions.patch |  51 +++++++
 pkgs/by-name/os/oscgoesbrrr/package.nix       | 124 ++++++++++++++++++
 2 files changed, 175 insertions(+)
 create mode 100644 pkgs/by-name/os/oscgoesbrrr/10-hardcode-versions.patch
 create mode 100644 pkgs/by-name/os/oscgoesbrrr/package.nix

diff --git a/pkgs/by-name/os/oscgoesbrrr/10-hardcode-versions.patch b/pkgs/by-name/os/oscgoesbrrr/10-hardcode-versions.patch
new file mode 100644
index 000000000000..90dea0155f87
--- /dev/null
+++ b/pkgs/by-name/os/oscgoesbrrr/10-hardcode-versions.patch
@@ -0,0 +1,51 @@
+Author: lactose <mail@lactose.dev>
+
+Fix for hardcoded versions. Also fills in package version in package.json
+
+Index: OscGoesBrrr/.nvmrc
+===================================================================
+--- OscGoesBrrr.orig/.nvmrc
++++ OscGoesBrrr/.nvmrc
+@@ -1,1 +1,1 @@
+-24.14.0
++@NODE_VERSION@
+Index: OscGoesBrrr/package.json
+===================================================================
+--- OscGoesBrrr.orig/package.json
++++ OscGoesBrrr/package.json
+@@ -1,6 +1,6 @@
+ {
+   "name": "OscGoesBrrr",
+-  "version": "0.0.0-dev",
++  "version": "@OGB_VERSION@",
+   "type": "module",
+   "description": "Haptics for VRChat",
+   "author": {
+@@ -19,7 +19,7 @@
+   "repository": "https://github.com/OscToys/OscGoesBrrr",
+   "license": "CC BY-NC-SA 4.0",
+   "engines": {
+-    "node": "24.14.0"
++    "node": "@NODE_VERSION@"
+   },
+   "devDependencies": {
+     "@emotion/cache": "^11.14.0",
+@@ -108,5 +108,5 @@
+   "optionalDependencies": {
+     "native-reg": "^1.1.1"
+   },
+-  "packageManager": "pnpm@10.30.3"
++  "packageManager": "pnpm@@PNPM_VERSION@"
+ }
+Index: OscGoesBrr/pnpm-workspace.yaml
+===================================================================
+--- OscGoesBrrr.orig/pnpm-workspace.yaml
++++ OscGoesBrrr/pnpm-workspace.yaml
+@@ -1,5 +1,5 @@
+ onlyBuiltDependencies:
+   - electron
+ minimumReleaseAge: 10080
+-useNodeVersion: 24.14.0
++useNodeVersion: @NODE_VERSION@
+ engineStrict: true
+ 
diff --git a/pkgs/by-name/os/oscgoesbrrr/package.nix b/pkgs/by-name/os/oscgoesbrrr/package.nix
new file mode 100644
index 000000000000..8dbd22803bd1
--- /dev/null
+++ b/pkgs/by-name/os/oscgoesbrrr/package.nix
@@ -0,0 +1,124 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchPnpmDeps,
+  copyDesktopItems,
+  makeDesktopItem,
+  makeWrapper,
+  replaceVars,
+  iconConvTools,
+  nodejs-slim_24,
+  pnpmConfigHook,
+  pnpm_10,
+  electron_41,
+  nix-update-script,
+}:
+let
+  nodejs-slim = nodejs-slim_24;
+  pnpm = pnpm_10.override { inherit nodejs-slim; };
+  electron = electron_41;
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "oscgoesbrrr";
+  version = "2.1.20";
+
+  src = fetchFromGitHub {
+    owner = "OscToys";
+    repo = "OscGoesBrrr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aAA257kevw/dmfzKSyUk8VyClpZUvrEgAQsox3hjWgk=";
+  };
+
+  patches = [
+    (replaceVars ./10-hardcode-versions.patch {
+      OGB_VERSION = finalAttrs.version;
+      NODE_VERSION = nodejs-slim.version;
+      PNPM_VERSION = pnpm.version;
+    })
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    nodejs-slim
+    pnpmConfigHook
+    pnpm
+    makeWrapper
+    copyDesktopItems
+    iconConvTools
+  ];
+
+  buildInputs = [ electron ];
+
+  pnpmDeps = fetchPnpmDeps {
+    inherit (finalAttrs) pname version src;
+    inherit pnpm;
+    hash = "sha256-bUdHtHBDC/W1Gjp6By+5Q4d1+7THntLT7JszvbnP+HQ=";
+    fetcherVersion = 3;
+  };
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "oscgoesbrrr";
+      type = "Application";
+      desktopName = "OscGoesBrrr";
+      genericName = "VRChat OSC Haptics Dashboard";
+      exec = "OscGoesBrrr";
+      icon = "oscgoesbrrr";
+      comment = "Make haptics in real life go BRRR from VRChat";
+      categories = [ "Utility" ];
+      keywords = [
+        "OSC"
+        "OGB"
+        "VRChat"
+      ];
+    })
+  ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    pnpm run build
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    # install electron bundle
+    mkdir -p $out/lib/OscGoesBrrr/app
+    cp app/main.bundle.js $out/lib/OscGoesBrrr/
+    cp app/preload.js app/*.html app/*.png app/*.ico $out/lib/OscGoesBrrr/app/
+    echo '{"name":"OscGoesBrrr","version":"${finalAttrs.version}","type": "module","main":"main.bundle.js"}' \
+      > $out/lib/OscGoesBrrr/package.json
+
+
+    # generate icons
+    icoFileToHiColorTheme src/icons/ogb-logo.ico oscgoesbrrr $out
+
+    # create electron wrapper application
+    mkdir -p $out/bin
+    makeWrapper ${electron}/bin/electron $out/bin/OscGoesBrrr \
+      --add-flags $out/lib/OscGoesBrrr
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Graphical OSC haptic control dashboard for VRChat";
+    longDescription = ''
+      OscGoesBrrr provides a bridge for VRChat SPS and TPS plugs and sockets to Intiface Central.
+      It also supports OSCQuery to allow other OSC applications to communicate to VRChat.
+    '';
+    homepage = "https://osc.toys";
+    changelog = "https://github.com/OscToys/OscGoesBrrr/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.cc-by-nc-sa-40;
+    maintainers = with lib.maintainers; [ lactose ];
+    mainProgram = "OscGoesBrrr";
+  };
+})
