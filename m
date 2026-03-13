From: "Myles Wirth" <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] longbridge-pro: init at 0.20.1
Date: Fri, 13 Mar 2026 01:25:23 +0000
Message-ID: <499434.patch.2ec2d6db343f@nixpkgs.nixlore.dev>
In-Reply-To: <499434@nixpkgs.nixlore.dev>
References: <499434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499434/commits/2ec2d6db343f9560e328fd426f25c6bbab7b71b6
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/lo/longbridge-pro/package.nix | 66 ++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/lo/longbridge-pro/package.nix

diff --git a/pkgs/by-name/lo/longbridge-pro/package.nix b/pkgs/by-name/lo/longbridge-pro/package.nix
new file mode 100644
index 000000000000..df57b783b124
--- /dev/null
+++ b/pkgs/by-name/lo/longbridge-pro/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  fetchurl,
+  stdenvNoCC,
+  _7zz,
+  nix-update-script,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "longbridge";
+  version = "0.20.1";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src =
+    let
+      arch = if stdenvNoCC.hostPlatform.isAarch64 then "aarch64" else "x86_64";
+    in
+    fetchurl {
+      url = "https://assets.lbkrs.com/github/release/longbridge-desktop/stable/longbridge-v${finalAttrs.version}-macos-${arch}.dmg";
+      hash =
+        {
+          aarch64 = "sha256-Tkf7pPzrHu4cL5bYnFKYjnsQpOyW73US2KH2BpgbuRU=";
+          x86_64 = "sha256-Qv3vvOl+/9xYCMVbTfIF07VvtE9E+1a5ZM+D0QTydKw=";
+        }
+        .${arch};
+    };
+
+  nativeBuildInputs = [ _7zz ];
+
+  unpackPhase = ''
+    runHook preUnpack
+    7zz x -snld $src
+    runHook postUnpack
+  '';
+
+  # The vendor DMG contains a top-level `Longbridge/` directory.
+  sourceRoot = "Longbridge/Longbridge.app";
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications/Longbridge.app"
+    cp -R . "$out/Applications/Longbridge.app"
+    # 7zz exposes HFS provenance streams as colon-named files; they are not
+    # bundle resources and make Apple's sealed-resource verification fail.
+    find "$out/Applications/Longbridge.app" -name '*:com.apple.provenance' -delete
+
+    mkdir -p "$out/bin"
+    ln -s "$out/Applications/Longbridge.app/Contents/MacOS/Longbridge" "$out/bin/longbridge"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Stock trading platform";
+    homepage = "https://longbridge.com/";
+    changelog = "https://longbridge.com/desktop/release-notes/v${finalAttrs.version}";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ philocalyst ];
+    mainProgram = "longbridge";
+    platforms = lib.platforms.darwin;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
