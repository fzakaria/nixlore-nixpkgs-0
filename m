From: "adi" <adithayyil@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] machine0: init at 1.0.164
Date: Mon, 31 Aug 2026 19:15:11 +0000
Message-ID: <558507.patch.d199c2648d47@nixpkgs.nixlore.dev>
In-Reply-To: <558507@nixpkgs.nixlore.dev>
References: <558507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558507/commits/d199c2648d47cf8f472da816e68dd061418895b9
X-GitHub-Login: adithayyil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/machine0/package.nix | 61 ++++++++++++++++++++++++++++
 pkgs/by-name/ma/machine0/update.sh   |  6 +++
 2 files changed, 67 insertions(+)
 create mode 100644 pkgs/by-name/ma/machine0/package.nix
 create mode 100755 pkgs/by-name/ma/machine0/update.sh

diff --git a/pkgs/by-name/ma/machine0/package.nix b/pkgs/by-name/ma/machine0/package.nix
new file mode 100644
index 000000000000..f2dccdaa9839
--- /dev/null
+++ b/pkgs/by-name/ma/machine0/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  makeWrapper,
+  nodejs,
+  openssh,
+  xdg-utils,
+  versionCheckHook,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "machine0";
+  version = "1.0.164";
+
+  src = fetchurl {
+    url = "https://registry.npmjs.org/@machine0/cli/-/cli-${finalAttrs.version}.tgz";
+    hash = "sha256-7BLWBUZcV7l4KTwf0RvIn2+z7P1w5Q4KWAwsiA1jHdw=";
+  };
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  # The published package has no dependencies: it is a single prebundled ESM
+  # file plus the entrypoint that loads it, so npm is not needed to install it.
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib/machine0
+    cp -r bin dist package.json $out/lib/machine0/
+
+    # ssh/ssh-keygen are called for `machine0 ssh` and key management,
+    # xdg-open to open the browser when logging in.
+    makeWrapper ${lib.getExe nodejs} $out/bin/machine0 \
+      --add-flags $out/lib/machine0/bin/entry.cjs \
+      --prefix PATH : ${
+        lib.makeBinPath ([ openssh ] ++ lib.optional stdenvNoCC.hostPlatform.isLinux xdg-utils)
+      }
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Cloud VMs from the CLI";
+    homepage = "https://machine0.io";
+    downloadPage = "https://www.npmjs.com/package/@machine0/cli";
+    license = lib.licenses.unfree;
+    mainProgram = "machine0";
+    maintainers = with lib.maintainers; [ adithayyil ];
+    platforms = lib.platforms.unix;
+    sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
+  };
+})
diff --git a/pkgs/by-name/ma/machine0/update.sh b/pkgs/by-name/ma/machine0/update.sh
new file mode 100755
index 000000000000..8f76666585b0
--- /dev/null
+++ b/pkgs/by-name/ma/machine0/update.sh
@@ -0,0 +1,6 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p nodejs nix-update
+
+set -euo pipefail
+
+nix-update machine0 --version "$(npm view @machine0/cli version)"
