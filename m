From: "Noderyos" <vincent.bsod@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] jaero: init at 1.0.4.14
Date: Tue, 11 Nov 2025 14:56:41 +0000
Message-ID: <460681.patch.25bd02d0f66e@nixpkgs.nixlore.dev>
In-Reply-To: <460681@nixpkgs.nixlore.dev>
References: <460681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460681/commits/25bd02d0f66e0c9a29b9967ed524eb8c1e752f15
X-GitHub-Login: Noderyos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jaero/package.nix | 79 +++++++++++++++++++++++++++++++
 1 file changed, 79 insertions(+)
 create mode 100644 pkgs/by-name/ja/jaero/package.nix

diff --git a/pkgs/by-name/ja/jaero/package.nix b/pkgs/by-name/ja/jaero/package.nix
new file mode 100644
index 000000000000..a2945aa3de7b
--- /dev/null
+++ b/pkgs/by-name/ja/jaero/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  libsForQt5,
+  libacars,
+  libcorrect,
+  libvorbis,
+  zeromq,
+  qmqtt,
+  makeWrapper,
+}:
+
+let
+  jfft-src = fetchFromGitHub {
+    owner = "jontio";
+    repo = "JFFT";
+    rev = "4b74486e58e1d266f1cc3c570f3d073d40c353d6";
+    hash = "sha256-GDagnbbYT6Xn8IQ7YH7giBiNqSYYkyyTqInlvT5TZZA=";
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "jaero";
+  version = "1.0.4.14-unstable-2023-11-21";
+
+  src = fetchFromGitHub {
+    owner = "jontio";
+    repo = "JAERO";
+    rev = "1d4e515921244aec1d85a03f5f38b4e7818fdbe6";
+    hash = "sha256-/miAV87IyeOid4srLL25Ec+3Up47Aox2TsI3E3UQanw=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/JAERO";
+
+  preConfigure = ''
+    substituteInPlace JAERO.pro \
+      --replace-fail "QT       += multimedia core network gui svg sql qmqtt" \
+                     "QT       += multimedia core network gui svg sql" \
+      --replace-fail "JFFT_PATH = ../../JFFT/" "JFFT_PATH = ${jfft-src}" \
+      --replace-fail "INSTALL_PATH = /opt/jaero" "INSTALL_PATH = ${placeholder "out"}" \
+      --replace-fail "/usr" "${placeholder "out"}"
+      cat >> JAERO.pro <<"EOF"
+        LIBS += -L${qmqtt}/lib -lqmqtt
+      EOF
+  '';
+
+  buildInputs = [
+    qmqtt
+    libacars
+    libcorrect
+    libvorbis
+    zeromq
+  ]
+  ++ (with libsForQt5; [
+    qtbase
+    qcustomplot
+    qtmultimedia
+    qtsvg
+  ]);
+
+  nativeBuildInputs = with libsForQt5; [
+    qmake
+    wrapQtAppsHook
+    makeWrapper
+  ];
+
+  postInstall = ''
+    mkdir -p $out/bin
+    mv $out/JAERO $out/bin/JAERO
+  '';
+
+  meta = {
+    description = "SatCom ACARS demodulator and decoder for the Aero standard";
+    homepage = "https://github.com/jontio/JAERO";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ noderyos ];
+  };
+})
