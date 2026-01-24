From: "Ariel Ebersberger" <ariel@ebersberger.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] obsbot-camera-control: init at 1.3.0
Date: Sat, 24 Jan 2026 23:08:58 +0000
Message-ID: <483492.patch.2980e8bf2662@nixpkgs.nixlore.dev>
In-Reply-To: <483492@nixpkgs.nixlore.dev>
References: <483492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483492/commits/2980e8bf2662bd3b666b622a4e034a00e0b5e1a5
X-GitHub-Login: justanotherariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ob/obsbot-camera-control/package.nix      | 80 +++++++++++++++++++
 1 file changed, 80 insertions(+)
 create mode 100644 pkgs/by-name/ob/obsbot-camera-control/package.nix

diff --git a/pkgs/by-name/ob/obsbot-camera-control/package.nix b/pkgs/by-name/ob/obsbot-camera-control/package.nix
new file mode 100644
index 000000000000..79aad120c75a
--- /dev/null
+++ b/pkgs/by-name/ob/obsbot-camera-control/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  pipewire,
+  makeWrapper,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "obsbot-camera-control";
+  version = "1.3.0";
+
+  src = fetchFromGitHub {
+    owner = "aaronsb";
+    repo = "obsbot-camera-control";
+    rev = "v${version}";
+    hash = "sha256-Q9Y+TpD0W0CdFYrDNfi5CvF9crViCiSzc+nJUBh6MGI=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtmultimedia
+  ];
+
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE=Release"
+    "-DCMAKE_SKIP_BUILD_RPATH=ON"
+    "-DCMAKE_BUILD_WITH_INSTALL_RPATH=ON"
+    "-DCMAKE_INSTALL_RPATH=${placeholder "out"}/lib"
+  ];
+
+  qtWrapperArgs = [
+    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ pipewire ]}"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+
+    # Install binaries
+    install -Dm755 ../bin/obsbot-gui $out/bin/obsbot-gui
+    install -Dm755 ../bin/obsbot-cli $out/bin/obsbot-cli
+
+    # Install SDK library
+    install -Dm755 ../sdk/lib/libdev.so.1.0.2 $out/lib/libdev.so.1.0.2
+    ln -s libdev.so.1.0.2 $out/lib/libdev.so.1
+    ln -s libdev.so.1.0.2 $out/lib/libdev.so
+
+    # Install desktop file
+    install -Dm644 ../obsbot-control.desktop $out/share/applications/obsbot-control.desktop
+
+    # Install icon
+    install -Dm644 ../resources/icons/camera.svg $out/share/icons/hicolor/scalable/apps/obsbot-control.svg
+
+    # Install license
+    install -Dm644 ../LICENSE $out/share/licenses/${pname}/LICENSE
+
+    # Install systemd and modprobe configs
+    install -Dm644 ../resources/modprobe.d/obsbot-virtual-camera.conf $out/lib/modprobe.d/obsbot-virtual-camera.conf
+    install -Dm644 ../resources/systemd/obsbot-virtual-camera.service $out/lib/systemd/system/obsbot-virtual-camera.service
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Native Linux control app for OBSBOT cameras with PTZ, auto-framing, presets, and live preview";
+    homepage = "https://github.com/aaronsb/obsbot-camera-control";
+    license = licenses.mit;
+    platforms = platforms.linux;
+    maintainers = with lib.maintainers; [ justanotherariel ];
+    mainProgram = "obsbot-gui";
+  };
+}
