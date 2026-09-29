From: "Jose Luis Pereira" <onaips@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dmenu-mac: init at 0.8.0
Date: Tue, 29 Sep 2026 13:56:27 +0000
Message-ID: <568272.patch.4aa6b8dba5ef@nixpkgs.nixlore.dev>
In-Reply-To: <568272@nixpkgs.nixlore.dev>
References: <568272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568272/commits/4aa6b8dba5ef7bcbbd73e93830077cc32d42bcf0
X-GitHub-Login: oNaiPs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Keyboard-only application launcher for macOS.
https://github.com/oNaiPs/dmenu-mac

Assisted-by: Claude Code (Claude Opus 5.5, claude-opus-5-5)
---
 pkgs/by-name/dm/dmenu-mac/package.nix | 54 +++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)
 create mode 100644 pkgs/by-name/dm/dmenu-mac/package.nix

diff --git a/pkgs/by-name/dm/dmenu-mac/package.nix b/pkgs/by-name/dm/dmenu-mac/package.nix
new file mode 100644
index 000000000000..50b12880a1bc
--- /dev/null
+++ b/pkgs/by-name/dm/dmenu-mac/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  unzip,
+  nix-update-script,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "dmenu-mac";
+  version = "0.8.0";
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  # Upstream builds with Xcode; install the signed and notarized release,
+  # like maccy and aerospace do, so the app keeps its Developer ID signature.
+  src = fetchurl {
+    url = "https://github.com/oNaiPs/dmenu-mac/releases/download/${finalAttrs.version}/dmenu-mac.zip";
+    hash = "sha256-6SIzisxQmjWIICb7Zva5RnnliM2Gf6TrVylCC2xZqLA=";
+  };
+
+  nativeBuildInputs = [ unzip ];
+
+  sourceRoot = ".";
+
+  dontConfigure = true;
+  dontBuild = true;
+  # Keep the Developer ID signature and notarization intact.
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications $out/bin
+    cp -R dmenu-mac.app $out/Applications/
+    ln -s $out/Applications/dmenu-mac.app/Contents/Resources/dmenu-mac $out/bin/dmenu-mac
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Keyboard-only application launcher for macOS";
+    homepage = "https://github.com/oNaiPs/dmenu-mac";
+    changelog = "https://github.com/oNaiPs/dmenu-mac/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.onaips ];
+    mainProgram = "dmenu-mac";
+    platforms = lib.platforms.darwin;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
