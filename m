From: "ign1x" <ign1x@ign1x.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] deepseek-harness-desktop: init at 0.17.2
Date: Sat, 26 Sep 2026 07:31:54 +0000
Message-ID: <567080.patch.da4edc7119b0@nixpkgs.nixlore.dev>
In-Reply-To: <567080@nixpkgs.nixlore.dev>
References: <567080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567080/commits/da4edc7119b0d0965510c518a267c08f27f99b87
X-GitHub-Login: Ign1x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (OpenAI GPT-6)
---
 maintainers/maintainer-list.nix               |  5 +
 .../de/deepseek-harness-desktop/package.nix   | 96 +++++++++++++++++++
 2 files changed, 101 insertions(+)
 create mode 100644 pkgs/by-name/de/deepseek-harness-desktop/package.nix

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
diff --git a/pkgs/by-name/de/deepseek-harness-desktop/package.nix b/pkgs/by-name/de/deepseek-harness-desktop/package.nix
new file mode 100644
index 000000000000..d7194001b3f8
--- /dev/null
+++ b/pkgs/by-name/de/deepseek-harness-desktop/package.nix
@@ -0,0 +1,96 @@
+{
+  autoPatchelfHook,
+  cairo,
+  dbus,
+  dpkg,
+  fetchurl,
+  gdk-pixbuf,
+  glib,
+  glib-networking,
+  gtk3,
+  lib,
+  libayatana-appindicator,
+  libx11,
+  libxtst,
+  libsoup_3,
+  nix-update-script,
+  openssl,
+  stdenv,
+  webkitgtk_4_1,
+  wrapGAppsHook3,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "deepseek-harness-desktop";
+  version = "0.17.2";
+
+  src = fetchurl {
+    url = "https://github.com/dsh-tauri/deepseek-harness-desktop/releases/download/v${finalAttrs.version}/Deepseek.Harness.Desktop_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-RUFWWt0bwz7zWyB/Kp9nxqxGZmbBe2WNKxRxBTB96Ig=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    dpkg
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    cairo
+    dbus
+    gdk-pixbuf
+    glib
+    glib-networking
+    gtk3
+    libx11
+    libxtst
+    libsoup_3
+    openssl
+    webkitgtk_4_1
+    stdenv.cc.cc.lib
+  ];
+
+  # Tauri loads the status indicator library at runtime rather than linking it.
+  runtimeDependencies = [ libayatana-appindicator ];
+
+  dontUnpack = true;
+  dontStrip = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    dpkg-deb -x "$src" "$out"
+    mv "$out/usr/bin" "$out/bin"
+    mv "$out/usr/lib" "$out/lib"
+    mv "$out/usr/share" "$out/share"
+    rmdir "$out/usr"
+
+    mv "$out/share/applications/Deepseek Harness Desktop.desktop" \
+      "$out/share/applications/deepseek-harness-desktop.desktop"
+    substituteInPlace "$out/share/applications/deepseek-harness-desktop.desktop" \
+      --replace-fail 'Exec=deepseek-harness-desktop' "Exec=$out/bin/deepseek-harness-desktop"
+
+    runHook postInstall
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --set-default WEBKIT_DISABLE_COMPOSITING_MODE 1
+      --set-default WEBKIT_DISABLE_DMABUF_RENDERER 1
+    )
+  '';
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--use-github-releases" ];
+  };
+
+  meta = {
+    description = "Desktop application for DeepSeek Harness";
+    homepage = "https://github.com/dsh-tauri/deepseek-harness-desktop";
+    changelog = "https://github.com/dsh-tauri/deepseek-harness-desktop/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ign1x ];
+    mainProgram = "deepseek-harness-desktop";
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+})
