From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] passepartout: 3.12.2
Date: Thu, 14 May 2026 17:04:26 +0000
Message-ID: <520151.patch.20f3df673ae4@nixpkgs.nixlore.dev>
In-Reply-To: <520151@nixpkgs.nixlore.dev>
References: <520151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520151/commits/20f3df673ae4d9215a52c56fdd8b50d1e6d6af68
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/pa/passepartout/package.nix | 70 ++++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/pa/passepartout/package.nix

diff --git a/pkgs/by-name/pa/passepartout/package.nix b/pkgs/by-name/pa/passepartout/package.nix
new file mode 100644
index 000000000000..ecd9a8b9dbd8
--- /dev/null
+++ b/pkgs/by-name/pa/passepartout/package.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  nix-update-script,
+  _7zz,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "passepartout";
+  version = "3.12.2";
+
+  src = fetchurl (
+    {
+      aarch64-darwin = {
+        url = "https://github.com/partout-io/passepartout/releases/download/v${finalAttrs.version}/Passepartout.arm64.dmg";
+        hash = "sha256-92F/GCl8fvrPIaaiTepdPeR2iQruYEslqJTavR9SNEU=";
+      };
+      x86_64-darwin = {
+        url = "https://github.com/partout-io/passepartout/releases/download/v${finalAttrs.version}/Passepartout.x86_64.dmg";
+        hash = "sha256-xHX2/EcvvI7AgZCDGI0xDJys3npLMyjDqXLLPeg8t/0=";
+      };
+    }
+    .${stdenvNoCC.hostPlatform.system}
+      or (throw "passepartout-${finalAttrs.version}: unsupported system ${stdenvNoCC.hostPlatform.system}")
+  );
+
+  sourceRoot = ".";
+
+  # Fetching from source, as requires Swift 6 compiler
+  # TODO: Switch to from-source build, targeting all platforms, when Swift 6 lands.
+  dontBuild = true;
+
+  nativeBuildInputs = [ _7zz ];
+
+  # APFS format is unsupported by undmg.
+  # Avoid extracting macOS extended attributes as files inside the app bundle.
+  unpackCmd = "7zz x -snld -xr'!*:com.apple.*' $curSrc";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications" "$out/bin"
+    cp -R Passepartout.app "$out/Applications"
+    ln -s "$out/Applications/Passepartout.app/Contents/MacOS/Passepartout" "$out/bin/passepartout"
+
+    runHook postInstall
+  '';
+
+  __structuredAttrs = true;
+  strictDeps = true;
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "VPN client for OpenVPN and WireGuard";
+    longDescription = ''
+      Passepartout is a VPN client for Apple platforms with support for
+      OpenVPN, WireGuard, on-demand rules, custom DNS and proxy settings,
+      custom routing, and provider presets.
+    '';
+    homepage = "https://passepartoutvpn.app/";
+    changelog = "https://github.com/partout-io/passepartout/releases/tag/v${finalAttrs.version}";
+    downloadPage = "https://github.com/partout-io/passepartout/releases";
+    license = lib.licenses.gpl3Only;
+    mainProgram = "passepartout";
+    maintainers = with lib.maintainers; [ philocalyst ];
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
