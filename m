From: "Neyts Zupan" <zupo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passlet: init at 0.11.0
Date: Mon, 16 Nov 2026 16:40:11 +0000
Message-ID: <589089.patch.e4c52f4a22be@nixpkgs.nixlore.dev>
In-Reply-To: <589089@nixpkgs.nixlore.dev>
References: <589089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589089/commits/e4c52f4a22bebf7a844a316881b2c691e11084a0
X-GitHub-Login: zupo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build the Linux CLI from source. On macOS download the signed app that
is required for protected Keychain access.

Assisted-by: Codex (GPT-6 Astra)
Assisted-by: Claude Code (Fable 5.2)
---
 pkgs/by-name/pa/passlet/package.nix | 100 ++++++++++++++++++++++++++++
 pkgs/by-name/pa/passlet/update.sh   |  13 ++++
 2 files changed, 113 insertions(+)
 create mode 100644 pkgs/by-name/pa/passlet/package.nix
 create mode 100755 pkgs/by-name/pa/passlet/update.sh

diff --git a/pkgs/by-name/pa/passlet/package.nix b/pkgs/by-name/pa/passlet/package.nix
new file mode 100644
index 000000000000..c6d12018ee0f
--- /dev/null
+++ b/pkgs/by-name/pa/passlet/package.nix
@@ -0,0 +1,100 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+  fetchurl,
+  git,
+  stdenvNoCC,
+  testers,
+  unzip,
+}:
+
+let
+  common = finalAttrs: {
+    __structuredAttrs = true;
+
+    pname = "passlet";
+    version = "0.11.0";
+
+    passthru.tests.version = testers.testVersion {
+      package = finalAttrs.finalPackage;
+      inherit (finalAttrs) version;
+    };
+    passthru.updateScript = ./update.sh;
+
+    meta = {
+      description = "Short-lived credentials for your agents";
+      homepage = "https://passlet.dev";
+      changelog = "https://github.com/ParetoSecurity/passlet/releases/tag/v${finalAttrs.version}";
+      license = lib.licenses.mit;
+      sourceProvenance = [
+        (
+          if stdenvNoCC.hostPlatform.isDarwin then
+            lib.sourceTypes.binaryNativeCode
+          else
+            lib.sourceTypes.fromSource
+        )
+      ];
+      maintainers = with lib.maintainers; [ zupo ];
+      mainProgram = "passlet";
+      platforms = [
+        "aarch64-darwin"
+        "aarch64-linux"
+        "x86_64-linux"
+      ];
+    };
+  };
+
+in
+if stdenvNoCC.hostPlatform.isDarwin then
+  stdenvNoCC.mkDerivation (
+    finalAttrs:
+    common finalAttrs
+    // {
+      # Protected Keychain access needs upstream's Developer ID signature and
+      # provisioning profile, which a build from source cannot have.
+      src = fetchurl {
+        url = "https://github.com/ParetoSecurity/passlet/releases/download/v${finalAttrs.version}/passlet_${finalAttrs.version}_macos.zip";
+        hash = "sha256-GSk0JBc3mfZJESIvJ/3jwLOwbq0KmK0IC0fIoEURqWw=";
+      };
+
+      nativeBuildInputs = [ unzip ];
+      sourceRoot = ".";
+      dontConfigure = true;
+      dontBuild = true;
+      # Rewriting the Mach-O files would invalidate the signature.
+      dontFixup = true;
+
+      installPhase = ''
+        runHook preInstall
+        mkdir -p "$out/Applications" "$out/bin"
+        cp -R Passlet.app "$out/Applications/"
+        ln -s "$out/Applications/Passlet.app/Contents/MacOS/passlet" "$out/bin/passlet"
+        runHook postInstall
+      '';
+    }
+  )
+else
+  buildGoModule (
+    finalAttrs:
+    common finalAttrs
+    // {
+      src = fetchFromGitHub {
+        owner = "ParetoSecurity";
+        repo = "passlet";
+        tag = "v${finalAttrs.version}";
+        hash = "sha256-GPTHMexasGAZx7D+sz92qUtg0AsqSaalL1hPIJ6aW38=";
+      };
+
+      vendorHash = "sha256-gQi/bK7ioj4isjiPLke1LdUssDqfvUv8ws/xKvP1HP4=";
+      nativeCheckInputs = [ git ];
+      env.CGO_ENABLED = 0;
+      # The Approver only works on macOS.
+      tags = [ "agentonly" ];
+      ldflags = [
+        "-X=main.version=${finalAttrs.version}"
+        "-s"
+        "-w"
+      ];
+    }
+  )
diff --git a/pkgs/by-name/pa/passlet/update.sh b/pkgs/by-name/pa/passlet/update.sh
new file mode 100755
index 000000000000..216e76082584
--- /dev/null
+++ b/pkgs/by-name/pa/passlet/update.sh
@@ -0,0 +1,13 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p common-updater-scripts nix-update
+
+set -euo pipefail
+
+# Upstream also pushes vX.Y.Z-prepare tags, which are not releases.
+nix-update passlet --system x86_64-linux --version-regex '^v(\d+\.\d+\.\d+)$'
+
+version=$(nix-instantiate --eval --raw -A passlet.version)
+url=$(nix-instantiate --eval --raw --system aarch64-darwin -A passlet.src.url)
+hash=$(nix-hash --to-sri --type sha256 "$(nix-prefetch-url "$url")")
+update-source-version passlet "$version" "$hash" \
+  --system=aarch64-darwin --ignore-same-version --ignore-same-hash
