From: "veyndan" <veyndan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] macs-fan-control: init at 1.5.19
Date: Sun, 16 Nov 2025 14:53:27 +0000
Message-ID: <462259.patch.c246090fb56d@nixpkgs.nixlore.dev>
In-Reply-To: <462259@nixpkgs.nixlore.dev>
References: <462259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462259/commits/c246090fb56dadb60067af05a1761000adde0c82
X-GitHub-Login: veyndan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macs-fan-control/package.nix | 37 ++++++++++++++++++++
 1 file changed, 37 insertions(+)
 create mode 100644 pkgs/by-name/ma/macs-fan-control/package.nix

diff --git a/pkgs/by-name/ma/macs-fan-control/package.nix b/pkgs/by-name/ma/macs-fan-control/package.nix
new file mode 100644
index 000000000000..aaaf951e4ae1
--- /dev/null
+++ b/pkgs/by-name/ma/macs-fan-control/package.nix
@@ -0,0 +1,37 @@
+{
+  fetchzip,
+  lib,
+  nix-update-script,
+  stdenvNoCC,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "macs-fan-control";
+  version = "1.5.19";
+
+  src = fetchzip {
+    url = "https://github.com/crystalidea/macs-fan-control/releases/download/v${finalAttrs.version}/macsfancontrol.zip";
+    hash = "sha256-2CODlhsSTAVg9S4byDRCztEDAHvsJ3asohNwgYLCNbc=";
+  };
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/Applications/Macs\ Fan\ Control.app
+    cp -R . $out/Applications/Macs\ Fan\ Control.app
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Control fans on Apple computers";
+    homepage = "https://crystalidea.com/macs-fan-control";
+    changelog = "https://github.com/crystalidea/macs-fan-control/releases/tag/v${finalAttrs.version}";
+    license = [ lib.licenses.unfree ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ veyndan ];
+    platforms = lib.platforms.darwin;
+  };
+})
