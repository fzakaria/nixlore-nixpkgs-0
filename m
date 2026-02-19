From: "MylesBolton" <git@MylesBolton.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] keeper-password-manager-desktop: init at 17.5.0
Date: Thu, 19 Feb 2026 14:50:10 +0000
Message-ID: <492126.patch.cf76ed4beb49@nixpkgs.nixlore.dev>
In-Reply-To: <492126@nixpkgs.nixlore.dev>
References: <492126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492126/commits/cf76ed4beb49a033e50df6988bb78d51e7429884
X-GitHub-Login: MylesBolton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keeper-desktop/package.nix | 118 +++++++++++++++++++++
 1 file changed, 118 insertions(+)
 create mode 100644 pkgs/by-name/ke/keeper-desktop/package.nix

diff --git a/pkgs/by-name/ke/keeper-desktop/package.nix b/pkgs/by-name/ke/keeper-desktop/package.nix
new file mode 100644
index 000000000000..5c75d0083ba2
--- /dev/null
+++ b/pkgs/by-name/ke/keeper-desktop/package.nix
@@ -0,0 +1,118 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+  makeWrapper,
+  libsecret,
+  pcsclite,
+  alsa-lib,
+  at-spi2-core,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  libxkbcommon,
+  mesa,
+  nspr,
+  nss,
+  pango,
+  udev,
+  libx11,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxrandr,
+  libxcb,
+  libglvnd,
+  libuuid,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "keeper-password-manager-desktop";
+  version = "17.5.0";
+
+  src = fetchurl {
+    url = "https://www.keepersecurity.com/desktop_electron/Linux/repo/deb/keeperpasswordmanager_${version}_amd64.deb";
+    hash = "sha256-aezUmacR4FcGRLM/tLpLAnCmt0hWilFLL20NwMPDI/o=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+    makeWrapper
+  ];
+
+  buildInputs = [
+    alsa-lib
+    at-spi2-core
+    cairo
+    cups
+    dbus
+    expat
+    gdk-pixbuf
+    glib
+    gtk3
+    libsecret
+    libxkbcommon
+    mesa
+    nspr
+    nss
+    pango
+    pcsclite
+    udev
+    libx11
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxrandr
+    libglvnd
+    libxcb
+    libuuid
+  ];
+
+  unpackPhase = ''
+    dpkg-deb --fsys-tarfile $src | tar -x --no-same-permissions --no-same-owner
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/lib $out/share
+
+    cp -r usr/lib/keeperpasswordmanager $out/lib/
+    cp -r usr/share/* $out/share/
+
+    makeWrapper $out/lib/keeperpasswordmanager/keeperpasswordmanager $out/bin/keeperpasswordmanager \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath [
+          libglvnd
+          udev
+          libuuid
+        ]
+      }" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
+
+    substituteInPlace $out/share/applications/keeperpasswordmanager.desktop \
+      --replace "Exec=/usr/lib/keeperpasswordmanager/keeperpasswordmanager" "Exec=$out/bin/keeperpasswordmanager" \
+      --replace "Exec=/opt/keeperpasswordmanager/keeperpasswordmanager" "Exec=$out/bin/keeperpasswordmanager"
+
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Keeper Password Manager Desktop App";
+    homepage = "https://keepersecurity.com";
+    license = licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    mainProgram = "keeperpasswordmanager";
+    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
+    maintainers = with maintainers; [ mylesbolton ];
+  };
+}
