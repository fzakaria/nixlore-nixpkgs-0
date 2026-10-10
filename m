From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] lasuite-docs-yhub-server: init at 6.0.4
Date: Sat, 10 Oct 2026 22:07:19 +0000
Message-ID: <572618.patch.f6d2fa767426@nixpkgs.nixlore.dev>
In-Reply-To: <572618@nixpkgs.nixlore.dev>
References: <572618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572618/commits/f6d2fa767426fccd1f520987fb0b1c3f618ceff5
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the replacement for lasuite-docs-collaboration-server.
The other package is still kept as it plays an important role in
migrating data.
---
 .../forked-yhub.patch                         | 30 +++++++
 .../la/lasuite-docs-yhub-server/package.nix   | 83 +++++++++++++++++++
 2 files changed, 113 insertions(+)
 create mode 100644 pkgs/by-name/la/lasuite-docs-yhub-server/forked-yhub.patch
 create mode 100644 pkgs/by-name/la/lasuite-docs-yhub-server/package.nix

diff --git a/pkgs/by-name/la/lasuite-docs-yhub-server/forked-yhub.patch b/pkgs/by-name/la/lasuite-docs-yhub-server/forked-yhub.patch
new file mode 100644
index 000000000000..03008cb771d7
--- /dev/null
+++ b/pkgs/by-name/la/lasuite-docs-yhub-server/forked-yhub.patch
@@ -0,0 +1,30 @@
+diff --git a/src/yhub-server/package.json b/src/yhub-server/package.json
+index ae6c47d77..e6ec4d140 100644
+--- a/src/yhub-server/package.json
++++ b/src/yhub-server/package.json
+@@ -17,7 +17,7 @@
+     "@aws-sdk/client-s3": "3.1146.0",
+     "@sentry/node": "10.75.0",
+     "@sentry/profiling-node": "10.75.0",
+-    "@y/hub": "0.10.1",
++    "@y/hub": "https://github.com/ma27/yhub#12f5c45dbcf32e682124f3e675fb7b95c0491c0f",
+     "@y/y": "14.0.0-rc.29",
+     "jose": "6.2.12",
+     "lru-cache": "11.5.3",
+diff --git a/src/yhub-server/yarn.lock b/src/yhub-server/yarn.lock
+index 59f9d9b95..17c0ed847 100644
+--- a/src/yhub-server/yarn.lock
++++ b/src/yhub-server/yarn.lock
+@@ -823,10 +823,9 @@
+   resolved "https://registry.yarnpkg.com/@y-crdt/yn/-/yn-0.1.4.tgz#8cd8329bcf0b30a7614a10fbd1018dde5ab54f45"
+   integrity sha512-BrRpTE4tvONSx+hYXbpZERu7Cx3/xyHFNXKNnBd9/maTJNsCGaVwfkfH3PN9fx/IrIXxa3GTjX0t8zJam273BQ==
+ 
+-"@y/hub@0.10.1":
++"@y/hub@https://github.com/ma27/yhub#12f5c45dbcf32e682124f3e675fb7b95c0491c0f":
+   version "0.10.1"
+-  resolved "https://registry.yarnpkg.com/@y/hub/-/hub-0.10.1.tgz#6e0145c1bdcab3ac26283a673ad850556b9e841f"
+-  integrity sha512-etcSmaZs4ItqArc0v+bwIixs03quzDBMGJWixpNHA27eZj+AutHMlykXWuSz6H41J/wGYPd6mCLdiYbSdiEGJQ==
++  resolved "https://github.com/ma27/yhub#12f5c45dbcf32e682124f3e675fb7b95c0491c0f"
+   dependencies:
+     "@y-crdt/yn" "^0.1.4"
+     "@y/protocols" "^1.0.6-rc.1"
diff --git a/pkgs/by-name/la/lasuite-docs-yhub-server/package.nix b/pkgs/by-name/la/lasuite-docs-yhub-server/package.nix
new file mode 100644
index 000000000000..330ed034e224
--- /dev/null
+++ b/pkgs/by-name/la/lasuite-docs-yhub-server/package.nix
@@ -0,0 +1,83 @@
+{
+  lib,
+  applyPatches,
+  fetchFromGitHub,
+  stdenv,
+  fetchYarnDeps,
+  nodejs,
+  fixup-yarn-lock,
+  yarn,
+  yarnConfigHook,
+  yarnBuildHook,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lasuite-docs-yhub-server";
+  version = "6.0.4";
+
+  src = applyPatches {
+    src = fetchFromGitHub {
+      owner = "suitenumerique";
+      repo = "docs";
+      tag = "v${finalAttrs.version}";
+      hash = "sha256-3tAH9apdBhxrwfn5+rFfs0O8YRt4RivcY4ou6opS3xQ=";
+    };
+
+    patches = [
+      ./forked-yhub.patch
+    ];
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  sourceRoot = "${finalAttrs.src.name}/src/yhub-server";
+
+  offlineCache = fetchYarnDeps {
+    yarnLock = "${finalAttrs.src}/src/yhub-server/yarn.lock";
+    hash = "sha256-luqVKWLcWJ9IZC4V+dAgx8BhW4EFEWEYyXCH0x4w+FM=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    fixup-yarn-lock
+    yarn
+    yarnConfigHook
+    yarnBuildHook
+    makeWrapper
+  ];
+
+  yarnBuildScript = "build";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{lib,bin}
+    cp -r dist node_modules $out/lib
+
+    makeWrapper ${lib.getExe nodejs} "$out/bin/yhub-server" \
+      --add-flags "--import $out/lib/dist/sentry.js $out/lib/dist/server.js" \
+      --set NODE_PATH "$out/lib/node_modules"
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/y-init-db \
+      --add-flags "$out/lib/node_modules/@y/hub/bin/init-db.js" \
+      --set NODE_PATH "$out/lib/node_modules"
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Collaborative note taking, wiki and documentation platform";
+    longDescription = ''
+      A collaborative note taking, wiki and documentation platform that scales.
+      Built with Django and React. Opensource alternative to Notion or Outline.
+    '';
+    homepage = "https://github.com/suitenumerique/docs";
+    changelog = "https://github.com/suitenumerique/docs/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    mainProgram = "yhub-server";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ma27 ];
+    platforms = lib.platforms.linux;
+  };
+})
