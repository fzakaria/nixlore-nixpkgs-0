From: "Maxim Moskalets" <Maxim.Moskalets@kaspersky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] yandexmusic: init at 5.67.0
Date: Wed, 10 Sep 2025 17:51:28 +0000
Message-ID: <441840.patch.735e01cbccb4@nixpkgs.nixlore.dev>
In-Reply-To: <441840@nixpkgs.nixlore.dev>
References: <441840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441840/commits/735e01cbccb483fdc0b7a794b928700089d12756
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ya/yandexmusic/package.nix | 66 +++++++++++++++++++++++++
 1 file changed, 66 insertions(+)
 create mode 100644 pkgs/by-name/ya/yandexmusic/package.nix

diff --git a/pkgs/by-name/ya/yandexmusic/package.nix b/pkgs/by-name/ya/yandexmusic/package.nix
new file mode 100644
index 000000000000..f929dddcc2c0
--- /dev/null
+++ b/pkgs/by-name/ya/yandexmusic/package.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  libuuid,
+  libsecret,
+  gtk3,
+  libnotify,
+  nss,
+  xorg,
+  at-spi2-core,
+  alsa-lib,
+  libgbm,
+}:
+stdenvNoCC.mkDerivation rec {
+  pname = "yandexmusic";
+  version = "5.67.0";
+  src = fetchurl {
+    url = "https://music-desktop-application.s3.yandex.net/stable/Yandex_Music_amd64_${version}.deb";
+    hash = "sha256-UyFqM8rNj7Z87VtqN3L3fQY/0UlAgJev3iQ2bGlybVw=";
+  };
+
+  buildInputs = [
+    libuuid
+    libsecret
+    gtk3
+    libnotify
+    nss
+    xorg.libXtst
+    at-spi2-core
+    alsa-lib
+    libgbm
+  ];
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/libexec $out/bin
+    cp -r "./opt/Яндекс Музыка" $out/libexec/yandexmusic
+    ln -s $out/libexec/yandexmusic/yandexmusic $out/bin/yandexmusic
+    cp -r ./usr/share $out/
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Personal recommendations, selections for any occasion and new music";
+    homepage = "https://music.yandex.ru/";
+    downloadPage = "https://music.yandex.ru/download/";
+    license = lib.licenses.unfree;
+    mainProgram = "yandexmusic";
+    maintainers = with lib.maintainers; [
+      maxmosk
+    ];
+    platforms = [
+      "x86_64-linux"
+    ];
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+}
