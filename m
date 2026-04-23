From: "lykaz" <luki63@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tidal-for-mac: init at 2.41.3.17
Date: Thu, 23 Apr 2026 11:25:20 +0000
Message-ID: <512749.patch.04ab91749789@nixpkgs.nixlore.dev>
In-Reply-To: <512749@nixpkgs.nixlore.dev>
References: <512749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512749/commits/04ab9174978900f5987ed7216aeeb602dbff1a64
X-GitHub-Login: lykaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tidal-for-mac/package.nix | 56 +++++++++++++++++++++++
 1 file changed, 56 insertions(+)
 create mode 100644 pkgs/by-name/ti/tidal-for-mac/package.nix

diff --git a/pkgs/by-name/ti/tidal-for-mac/package.nix b/pkgs/by-name/ti/tidal-for-mac/package.nix
new file mode 100644
index 000000000000..118dcf6e993f
--- /dev/null
+++ b/pkgs/by-name/ti/tidal-for-mac/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  fetchzip,
+  stdenvNoCC,
+  writeShellApplication,
+  curl,
+  jq,
+  common-updater-scripts,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "tidal-for-mac";
+  version = "2.41.3";
+
+  src = fetchzip {
+    url = "https://download.tidal.com/desktop/mac/TIDAL.arm64.${finalAttrs.version}.zip";
+    hash = "sha256-hkaxCWIIyEOl9dg9SkkRQUL3UA8+OcBPV9ICQOWTi+w=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/Applications/Tidal.app"
+    cp -R Contents "$out/Applications/Tidal.app/"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = lib.getExe (writeShellApplication {
+    name = "tidal-update-script";
+    runtimeInputs = [
+      curl
+      jq
+      common-updater-scripts
+    ];
+    text = ''
+      version=$(curl -s "https://formulae.brew.sh/api/cask/tidal.json" | jq -r '.version')
+      update-source-version tidal-for-mac "$version" --file=./pkgs/by-name/ti/tidal-for-mac/package.nix
+    '';
+  });
+
+  meta = {
+    description = "Native desktop client for Tidal";
+    homepage = "https://tidal.com/";
+    license = lib.licenses.unfree;
+    platforms = [ "aarch64-darwin" ];
+    maintainers = with lib.maintainers; [ lykaz ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
