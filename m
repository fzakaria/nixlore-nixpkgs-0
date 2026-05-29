From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meshtastic-desktop: init at 2.7.14
Date: Fri, 29 May 2026 11:57:22 +0000
Message-ID: <525542.patch.79290cfb7266@nixpkgs.nixlore.dev>
In-Reply-To: <525542@nixpkgs.nixlore.dev>
References: <525542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525542/commits/79290cfb7266c7fc09ac3bd3bba010dae6e53ac6
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/me/meshtastic-desktop/package.nix | 64 +++++++++++++++++++
 1 file changed, 64 insertions(+)
 create mode 100644 pkgs/by-name/me/meshtastic-desktop/package.nix

diff --git a/pkgs/by-name/me/meshtastic-desktop/package.nix b/pkgs/by-name/me/meshtastic-desktop/package.nix
new file mode 100644
index 000000000000..5a322547264d
--- /dev/null
+++ b/pkgs/by-name/me/meshtastic-desktop/package.nix
@@ -0,0 +1,64 @@
+{
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  dpkg,
+  makeBinaryWrapper,
+  gtk4,
+  alsa-lib,
+  lib,
+  libxtst,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "meshtastic-desktop";
+  version = "2.7.14";
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  src = fetchurl {
+    url = "https://github.com/meshtastic/Meshtastic-Android/releases/download/v${finalAttrs.version}-open.14/meshtastic-desktop_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-zwXuOQ70gBlNgcE7yDKOxQ0SEbNvDfFxD5+pRcPW1wQ=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    gtk4
+    alsa-lib
+    libxtst
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p {$out,$out/bin,$out/share}
+    cp -a opt/meshtastic-desktop $out/share/
+    ln -s "$out/share/meshtastic-desktop/bin/Meshtastic Desktop" $out/bin/
+
+    install -Dm644 opt/meshtastic-desktop/lib/meshtastic-desktop-Meshtastic_Desktop.desktop $out/share/applications/Meshtastic_Desktop.desktop
+
+    substituteInPlace $out/share/applications/Meshtastic_Desktop.desktop \
+      --replace-fail "/opt/meshtastic-desktop/bin/Meshtastic Desktop" "Meshtastic Desktop" \
+      --replace-fail "/opt/meshtastic-desktop/lib/Meshtastic_Desktop.png" "Meshtastic_Desktop.png"
+
+    install -Dm655 -t $out/share/icons/hicolor/scalable/apps opt/meshtastic-desktop/lib/Meshtastic_Desktop.png
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Desktop application for Meshtastic";
+    mainProgram = "Meshtastic Desktop";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.linux;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+})
