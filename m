From: "Techtix0" <techtix0@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] z-library: init at 2.4.3
Date: Thu, 24 Jul 2025 23:34:15 +0000
Message-ID: <428181.patch.ee13fbdd50d2@nixpkgs.nixlore.dev>
In-Reply-To: <428181@nixpkgs.nixlore.dev>
References: <428181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428181/commits/ee13fbdd50d27f564d5344d0e33f2dd0ca68fa3f
X-GitHub-Login: Techtix0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/z-library/package.nix | 61 +++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/so/z-library/package.nix

diff --git a/pkgs/by-name/so/z-library/package.nix b/pkgs/by-name/so/z-library/package.nix
new file mode 100644
index 000000000000..fa2a385dea43
--- /dev/null
+++ b/pkgs/by-name/so/z-library/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  libgcc,
+  atkmm,
+  gtk3,
+  fetchurl,
+  qt5,
+  dpkg,
+  cups,
+  autoPatchelfHook,
+  stdenv,
+}:
+stdenv.mkDerivation rec {
+  pname = "z-library";
+  version = "2.4.3";
+
+  src = fetchurl {
+    url = "https://s3proxy.cdn-zlib.sk/te_public_files/soft/linux/zlibrary-setup-latest.deb";
+    hash = "sha256-OywGJdVUAGxK+C14akbLzhkt/5QE6+lchPHteksOLLY=";
+  };
+
+  unpackCmd = "dpkg -x $curSrc source";
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs = with qt5; [
+    qtbase
+    qtsvg
+    qtwebengine
+    cups
+    libgcc
+    atkmm
+    gtk3
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    cp -r usr/share $out
+    cp -r opt $out
+
+    substituteInPlace $out/share/applications/z-library.desktop --replace-fail 'Exec=/opt/Z-Library/z-library' 'Exec=z-library'
+
+    ln -s $out/opt/Z-Library/z-library $out/bin/z-library
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Z-library desktop app";
+    homepage = "https://1lib.sk/";
+    license = lib.licenses.gpl3Only;
+    maintainers = [ lib.maintainers.Techtix0 ];
+    mainProgram = "$out/bin/z-library";
+  };
+}
