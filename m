From: "Filip Trplan" <info@trplan.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] helpwire-operator: init at 2.1.6.127
Date: Sat, 15 Nov 2025 12:25:08 +0000
Message-ID: <461899.patch.bb8763284bf8@nixpkgs.nixlore.dev>
In-Reply-To: <461899@nixpkgs.nixlore.dev>
References: <461899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461899/commits/bb8763284bf892ea922394d691931b392d1a5861
X-GitHub-Login: filiptrplan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/helpwire-operator/package.nix | 68 +++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/he/helpwire-operator/package.nix

diff --git a/pkgs/by-name/he/helpwire-operator/package.nix b/pkgs/by-name/he/helpwire-operator/package.nix
new file mode 100644
index 000000000000..b1b4a3d4d0bb
--- /dev/null
+++ b/pkgs/by-name/he/helpwire-operator/package.nix
@@ -0,0 +1,68 @@
+{
+  stdenv,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  xorg,
+  libgcc,
+  libGLU,
+  glib,
+  libXinerama,
+  libxkbcommon,
+  wayland,
+  freetype,
+  fontconfig,
+  lib,
+}:
+stdenv.mkDerivation rec {
+  name = "helpwire-operator";
+  pname = name;
+  version = "2.1.6.127";
+  meta = with lib; {
+    description = "A remote desktop access app to be used with the HelpWire web app.";
+    homepage = "https://helpwire.app";
+    license = licenses.unfreeRedistributable;
+    mainProgram = "helpwire-operator";
+    platforms = platforms.unix;
+    inherit version;
+  };
+  src = fetchurl {
+    url = "https://www.helpwire.app/downloads/operator/linux/helpwire-operator.deb";
+    sha256 = "04zkz90k279w8y1k0d4lz9xywjf0k2bccyj7l5rpaq53mvwvx6l8";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+  ];
+  buildInputs = [
+    xorg.libX11
+    stdenv.cc.cc.lib
+    libgcc
+    xorg.libXfixes
+    xorg.libXtst
+    libGLU
+    glib
+    libXinerama
+    libxkbcommon
+    wayland
+    freetype
+    fontconfig
+  ];
+  unpackPhase = "dpkg-deb -x $src .";
+  postUnpack = ''
+    patchelf --ignore-missing libpng16.so.16 $sourceRoot/opt/HelpWire/Operator/lib/libQt5Gui.so.5
+  '';
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share
+
+    mv usr/share/doc $out/share/doc
+    mv etc $out/etc
+    mv opt $out/opt
+    ln -s $out/opt/HelpWire/Operator/bin $out/bin
+
+    runHook postInstall
+  '';
+}
