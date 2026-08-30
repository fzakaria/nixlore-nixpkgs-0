From: "Philippe Loctaux" <p@philippeloctaux.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] zulip-macos: init at 5.12.4
Date: Sun, 30 Aug 2026 18:05:20 +0000
Message-ID: <558123.patch.45b785f83185@nixpkgs.nixlore.dev>
In-Reply-To: <558123@nixpkgs.nixlore.dev>
References: <558123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558123/commits/45b785f83185531fc825988fd7797e816055736f
X-GitHub-Login: deadbaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the `zulip` package exists but is only for linux,
this package gets the macos .app from upstream releases.
---
 pkgs/by-name/zu/zulip-macos/package.nix | 56 +++++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/zu/zulip-macos/package.nix

diff --git a/pkgs/by-name/zu/zulip-macos/package.nix b/pkgs/by-name/zu/zulip-macos/package.nix
new file mode 100644
index 000000000000..f44d10c4f97e
--- /dev/null
+++ b/pkgs/by-name/zu/zulip-macos/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  nix-update-script,
+  makeBinaryWrapper,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "zulip";
+  version = "5.12.4";
+
+  src = fetchurl {
+    url = "https://github.com/zulip/zulip-desktop/releases/download/v${version}/Zulip-${version}-arm64.zip";
+    hash = "sha256-kSiU+vk3KeNvyOcDWK4GeT09gBPFnm/DRk4WIpZIZlc=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  sourceRoot = ".";
+
+  nativeBuildInputs = [
+    unzip
+    makeBinaryWrapper
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/Applications
+    cp -R Zulip.app $out/Applications/
+    mkdir -p $out/bin
+    makeWrapper $out/Applications/Zulip.app/Contents/MacOS/Zulip $out/bin/zulip
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^v([0-9.]+)$"
+    ];
+  };
+
+  meta = {
+    description = "Desktop client for Zulip Chat on macOS";
+    homepage = "https://zulip.com";
+    changelog = "https://github.com/zulip/zulip-desktop/releases/tag/v${version}";
+    mainProgram = "zulip";
+    license = lib.licenses.asl20;
+    platforms = lib.platforms.darwin;
+    badPlatforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ deadbaed ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+}
