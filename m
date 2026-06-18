From: "vmfunc" <celeste@collar.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] strawberry-browser: init at 0.1.11
Date: Thu, 18 Jun 2026 07:40:27 +0000
Message-ID: <532910.patch.ad55dc2e86e7@nixpkgs.nixlore.dev>
In-Reply-To: <532910@nixpkgs.nixlore.dev>
References: <532910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532910/commits/ad55dc2e86e7d55cb4c2e61a9c5d1b825aa9131a
X-GitHub-Login: vmfunc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-4-8)
---
 .../by-name/st/strawberry-browser/package.nix | 48 +++++++++++++++++++
 pkgs/by-name/st/strawberry-browser/update.sh  |  9 ++++
 2 files changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/st/strawberry-browser/package.nix
 create mode 100755 pkgs/by-name/st/strawberry-browser/update.sh

diff --git a/pkgs/by-name/st/strawberry-browser/package.nix b/pkgs/by-name/st/strawberry-browser/package.nix
new file mode 100644
index 000000000000..34840be5254e
--- /dev/null
+++ b/pkgs/by-name/st/strawberry-browser/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  undmg,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "strawberry-browser";
+  version = "0.1.11";
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://strawberrybucket.com/strawberry-${finalAttrs.version}.dmg";
+    hash = "sha256-OwwBwJXfhPqPgF0TrZaxaju6+Mc4NygfzfEkSfh19qg=";
+  };
+
+  sourceRoot = "Strawberry.app";
+
+  nativeBuildInputs = [ undmg ];
+
+  # prebuilt, Developer ID signed, hardened-runtime bundle; leave it untouched so
+  # the signature stays valid
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications/Strawberry.app"
+    cp -R . "$out/Applications/Strawberry.app"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "AI-powered web browser";
+    homepage = "https://strawberrybrowser.com/";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ vmfunc ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    hydraPlatforms = [ ]; # unfree, prebuilt: nothing for Hydra to build
+  };
+})
diff --git a/pkgs/by-name/st/strawberry-browser/update.sh b/pkgs/by-name/st/strawberry-browser/update.sh
new file mode 100755
index 000000000000..e75c021f6b52
--- /dev/null
+++ b/pkgs/by-name/st/strawberry-browser/update.sh
@@ -0,0 +1,9 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq common-updater-scripts
+set -euo pipefail
+
+# upstream publishes the current macOS build in a small json endpoint rather than
+# tagged releases, so read the version from there and let the templated url follow
+version=$(curl -fsSL https://strawberrybrowser.com/api/download/version-info | jq -r '.mac.version')
+
+update-source-version strawberry-browser "$version"
