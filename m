From: "Ariel Ebersberger" <ariel@ebersberger.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obsbot-camera-control: init at 1.3.0
Date: Thu, 23 Jul 2026 08:49:24 +0000
Message-ID: <544812.patch.e6c96a51f6bb@nixpkgs.nixlore.dev>
In-Reply-To: <544812@nixpkgs.nixlore.dev>
References: <544812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544812/commits/e6c96a51f6bb2f5c5642572189ef2a338106464c
X-GitHub-Login: justanotherariel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ob/obsbot-camera-control/package.nix      | 86 +++++++++++++++++++
 1 file changed, 86 insertions(+)
 create mode 100644 pkgs/by-name/ob/obsbot-camera-control/package.nix

diff --git a/pkgs/by-name/ob/obsbot-camera-control/package.nix b/pkgs/by-name/ob/obsbot-camera-control/package.nix
new file mode 100644
index 000000000000..bc65f7a447a5
--- /dev/null
+++ b/pkgs/by-name/ob/obsbot-camera-control/package.nix
@@ -0,0 +1,86 @@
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
+  strictDeps = true;
+  __structuredAttrs = true;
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
+    "--prefix"
+    "LD_LIBRARY_PATH"
+    ":"
+    (lib.makeLibraryPath [ pipewire ])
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
