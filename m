From: "Duncan Dean" <git@dunxen.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librevna: init at 1.6.5
Date: Sat, 27 Sep 2025 09:19:42 +0000
Message-ID: <446590.patch.fae658c82c74@nixpkgs.nixlore.dev>
In-Reply-To: <446590@nixpkgs.nixlore.dev>
References: <446590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446590/commits/fae658c82c74659b0229bc575bc53dc8ed74fd9b
X-GitHub-Login: dunxen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/librevna/package.nix | 84 ++++++++++++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/li/librevna/package.nix

diff --git a/pkgs/by-name/li/librevna/package.nix b/pkgs/by-name/li/librevna/package.nix
new file mode 100644
index 000000000000..ff4074a56285
--- /dev/null
+++ b/pkgs/by-name/li/librevna/package.nix
@@ -0,0 +1,84 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  apple-sdk_14,
+  git,
+  pkg-config,
+  qt6,
+  libusb1,
+  udev,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "librevna";
+  version = "1.6.5";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "jankae";
+    repo = "LibreVNA";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-uPVnjhbFXP1Z+pJuWDX4xqQGcmbJI8ElHq8fVXN0Qcc=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/Software/PC_Application/LibreVNA-GUI";
+
+  postPatch = ''
+    substituteInPlace resources/librevna.desktop \
+      --replace-fail Exec=/opt/LibreVNA-GUI Exec=$out/bin/LibreVNA-GUI
+  '';
+
+  nativeBuildInputs = [
+    git
+    pkg-config
+    qt6.qmake
+    qt6.qtsvg
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    libusb1
+  ]
+  ++ lib.optional stdenv.hostPlatform.isLinux udev
+  ++ lib.optional stdenv.hostPlatform.isDarwin apple-sdk_14;
+
+  strictDeps = true;
+
+  installPhase =
+    if stdenv.hostPlatform.isDarwin then
+      ''
+        runHook preInstall
+
+        mkdir -p $out/{Applications,bin}
+        mv LibreVNA-GUI.app $out/Applications
+        ln -s $out/Applications/LibreVNA-GUI.app/Contents/MacOS/LibreVNA-GUI $out/bin/LibreVNA-GUI
+
+        runHook postInstall
+      ''
+    else
+      ''
+        runHook preInstall
+
+        install -Dm755 LibreVNA-GUI -t $out/bin
+        install -Dm644 ../51-vna.rules -t $out/etc/udev/rules.d
+        install -Dm644 resources/librevna.desktop -t $out/share/applications
+        install -Dm644 resources/librevna.png -t $out/share/pixmaps
+
+        runHook postInstall
+      '';
+
+  meta = {
+    changelog = "https://github.com/jankae/LibreVNA/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/jankae/LibreVNA/";
+    description = "100kHz to 6GHz 2 port USB based VNA";
+    mainProgram = "LibreVNA-GUI";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.unix;
+
+    maintainers = with lib.maintainers; [
+      dunxen
+    ];
+  };
+})
