From: "sergioia-dev" <sergioidarraga2110@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] orca-ade: init at 1.4.285
Date: Tue, 01 Dec 2026 21:41:29 +0000
Message-ID: <596292.patch.9d955bae4e03@nixpkgs.nixlore.dev>
In-Reply-To: <596292@nixpkgs.nixlore.dev>
References: <596292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596292/commits/9d955bae4e0317a31e84fd156a7076098f504c89
X-GitHub-Login: sergioia-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/or/orca-ade/package.nix | 155 +++++++++++++++++++++++++++
 1 file changed, 155 insertions(+)
 create mode 100644 pkgs/by-name/or/orca-ade/package.nix

diff --git a/pkgs/by-name/or/orca-ade/package.nix b/pkgs/by-name/or/orca-ade/package.nix
new file mode 100644
index 000000000000..91ff6a366a73
--- /dev/null
+++ b/pkgs/by-name/or/orca-ade/package.nix
@@ -0,0 +1,155 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  copyDesktopItems,
+  dpkg,
+  makeDesktopItem,
+  makeWrapper,
+  alsa-lib,
+  at-spi2-core,
+  cairo,
+  cups,
+  dbus,
+  expat,
+  gdk-pixbuf,
+  glib,
+  gtk3,
+  libdrm,
+  libgbm,
+  libnotify,
+  libsecret,
+  libxkbcommon,
+  libXScrnSaver,
+  libx11,
+  libxcb,
+  libxcomposite,
+  libxdamage,
+  libxext,
+  libxfixes,
+  libxrandr,
+  libxshmfence,
+  nspr,
+  nss,
+  pango,
+  systemd,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "orca-ade";
+  version = "1.4.285";
+
+  # Upstream ships an Electron app only, so this repacks the official .deb.
+  src = fetchurl {
+    url = "https://github.com/stablyai/orca/releases/download/v${version}/orca-ide_${version}_amd64.deb";
+    hash = "sha256-J1UuOihSx2Y7exdHE+NqimDSnSJeWyslO0w6rTlNzEs=";
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    copyDesktopItems
+    dpkg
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
+    libdrm
+    libgbm
+    libnotify
+    libsecret
+    libxkbcommon
+    libXScrnSaver
+    libx11
+    libxcb
+    libxcomposite
+    libxdamage
+    libxext
+    libxfixes
+    libxrandr
+    libxshmfence
+    nspr
+    nss
+    pango
+    systemd
+  ];
+
+  # The bundled musl binaries belong to the sandboxed agent runtime.
+  autoPatchelfIgnoreMissingDeps = [ "libc.musl-x86_64.so.1" ];
+
+  unpackPhase = ''
+    runHook preUnpack
+    dpkg-deb -x $src .
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/lib $out/bin
+    cp -r opt/Orca $out/lib/orca-ade
+
+    # Upstream's launcher finds the Electron binary next to resources/.
+    makeWrapper $out/lib/orca-ade/resources/bin/orca-ide $out/bin/orca-ide \
+      --chdir $out/lib/orca-ade
+    ln -s orca-ide $out/bin/orca
+    ln -s orca-ide $out/bin/orca-ade
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "orca-ide";
+      desktopName = "Orca";
+      genericName = "IDE";
+      comment = meta.description;
+      exec = "orca-ide %U";
+      icon = "orca-ide";
+      terminal = false;
+      categories = [
+        "Development"
+        "IDE"
+      ];
+      mimeTypes = [
+        "text/markdown"
+        "text/csv"
+        "text/tab-separated-values"
+        "x-scheme-handler/orca"
+      ];
+      startupWMClass = "orca";
+      keywords = [
+        "IDE"
+        "agent"
+        "AI"
+        "coding"
+        "terminal"
+        "git"
+        "worktree"
+      ];
+    })
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share
+    cp -r usr/share/icons $out/share/
+  '';
+
+  meta = {
+    description = "IDE for parallel agentic development";
+    homepage = "https://github.com/stablyai/orca";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sergioia-dev ];
+    mainProgram = "orca-ade";
+    platforms = [ "x86_64-linux" ];
+  };
+}
