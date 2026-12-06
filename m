From: "liamthexpl0rer" <liamthexpl0rer@l14mx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pirate-radio-launcher: init at 0.14.0
Date: Sun, 06 Dec 2026 18:55:51 +0000
Message-ID: <598414.patch.4d53bc0a2fe5@nixpkgs.nixlore.dev>
In-Reply-To: <598414@nixpkgs.nixlore.dev>
References: <598414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598414/commits/4d53bc0a2fe58ca986668842c0e8531520fd3ca4
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pi/pirate-radio-launcher/package.nix      | 80 +++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/pi/pirate-radio-launcher/package.nix

diff --git a/pkgs/by-name/pi/pirate-radio-launcher/package.nix b/pkgs/by-name/pi/pirate-radio-launcher/package.nix
new file mode 100644
index 000000000000..c771216bd715
--- /dev/null
+++ b/pkgs/by-name/pi/pirate-radio-launcher/package.nix
@@ -0,0 +1,80 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  openssl,
+  glib,
+  gtk3,
+  gdk-pixbuf,
+  cairo,
+  webkitgtk_4_1,
+  libsoup_3,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pirate-radio-launcher";
+  version = "0.14.0";
+
+  src = fetchurl {
+    url = "https://github.com/KnockoutCity-Pirate-Radio/PirateRadio-Artifacts/releases/download/launcher-v${finalAttrs.version}/Pirate.Radio.Launcher_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-LVQEhQQtiuBvAfXI+PxktREXhIcY79ui7wCoBp+571s=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    openssl
+    glib
+    gtk3
+    gdk-pixbuf
+    cairo
+    webkitgtk_4_1
+    libsoup_3
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir $out
+    mv usr/* $out
+
+    mv $out/bin/launcher $out/bin/pirate-radio-launcher
+    mv $out/share/applications/Pirate\ Radio\ Launcher.desktop $out/share/applications/pirate-radio-launcher.desktop
+
+    for icon in $out/share/icons/hicolor/*/apps/launcher.png; do
+      mv "$icon" "$(dirname "$icon")/pirate-radio-launcher.png"
+    done
+    substituteInPlace $out/share/applications/pirate-radio-launcher.desktop \
+      --replace-fail "Exec=launcher" "Exec=pirate-radio-launcher" \
+      --replace-fail "StartupWMClass=launcher" "StartupWMClass=pirate-radio-launcher" \
+      --replace-fail "Icon=launcher" "Icon=pirate-radio-launcher"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^launcher-v([0-9.]+)$"
+    ];
+  };
+
+  meta = {
+    description = "Unofficial launcher for the game Knockout City";
+    homepage = "https://kocity.cc/launcher";
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.liamthexpl0rer ];
+    mainProgram = "pirate-radio-launcher";
+    platforms = [ "x86_64-linux" ];
+  };
+})
