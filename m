From: "ign1x" <ign1x@ign1x.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pi-desktop: init at 0.15.8
Date: Sat, 26 Sep 2026 09:12:08 +0000
Message-ID: <567109.patch.e89e07a64993@nixpkgs.nixlore.dev>
In-Reply-To: <567109@nixpkgs.nixlore.dev>
References: <567109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567109/commits/e89e07a64993bec9a3117fb7b9a5ec0fda31ddbe
X-GitHub-Login: Ign1x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Package the Electron desktop release and track GitHub Releases.

Assisted-by: Codex (OpenAI GPT-6)
---
 maintainers/maintainer-list.nix        |   5 ++
 pkgs/by-name/pi/pi-desktop/package.nix | 117 +++++++++++++++++++++++++
 2 files changed, 122 insertions(+)
 create mode 100644 pkgs/by-name/pi/pi-desktop/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 44e6466a4f63..df915213a47e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12029,6 +12029,11 @@
     githubId = 55025025;
     name = "Feather Lin";
   };
+  ign1x = {
+    github = "Ign1x";
+    githubId = 115052661;
+    name = "Ign1x";
+  };
   igor-ramazanov = {
     email = "personal@igorramazanov.tech";
     github = "igor-ramazanov";
diff --git a/pkgs/by-name/pi/pi-desktop/package.nix b/pkgs/by-name/pi/pi-desktop/package.nix
new file mode 100644
index 000000000000..9152f28ece9e
--- /dev/null
+++ b/pkgs/by-name/pi/pi-desktop/package.nix
@@ -0,0 +1,117 @@
+{
+  alsa-lib,
+  at-spi2-atk,
+  at-spi2-core,
+  atk,
+  autoPatchelfHook,
+  cairo,
+  cups,
+  dbus,
+  dpkg,
+  expat,
+  fetchurl,
+  glib,
+  gtk3,
+  lib,
+  libdrm,
+  libgbm,
+  libnotify,
+  libsecret,
+  libx11,
+  libxcb,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxkbcommon,
+  libxrandr,
+  libxscrnsaver,
+  libxtst,
+  makeWrapper,
+  nspr,
+  nss,
+  nix-update-script,
+  pango,
+  stdenv,
+  systemd,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "pi-desktop";
+  version = "0.15.8";
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  src = fetchurl {
+    url = "https://github.com/vastsa/PI-Desktop/releases/download/v${finalAttrs.version}/pi-desktop_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-1nayhrsGCfXqyQ4k/fxFB7Lr3KD0mpw7nFhClUo3ss4=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    makeWrapper
+  ];
+  buildInputs = [
+    alsa-lib
+    at-spi2-atk
+    at-spi2-core
+    atk
+    cairo
+    cups
+    dbus
+    expat
+    glib
+    gtk3
+    libdrm
+    libgbm
+    libnotify
+    libsecret
+    libx11
+    libxcb
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxkbcommon
+    libxrandr
+    libxscrnsaver
+    libxtst
+    nspr
+    nss
+    pango
+    stdenv.cc.cc.lib
+    systemd
+  ];
+
+  dontUnpack = true;
+  dontStrip = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    dpkg-deb -x "$src" "$out"
+    mv "$out/usr/share" "$out/share"
+    rmdir "$out/usr"
+    mkdir -p "$out/bin"
+    makeWrapper "$out/opt/PI-Desktop/pi-desktop" "$out/bin/pi-desktop"
+    substituteInPlace "$out/share/applications/pi-desktop.desktop" \
+      --replace-fail 'Exec=/opt/PI-Desktop/pi-desktop' "Exec=$out/bin/pi-desktop"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--use-github-releases" ];
+  };
+
+  meta = {
+    description = "Local-first AI coding agent desktop";
+    homepage = "https://github.com/vastsa/PI-Desktop";
+    changelog = "https://github.com/vastsa/PI-Desktop/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ ign1x ];
+    mainProgram = "pi-desktop";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
