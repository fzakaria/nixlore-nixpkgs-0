From: "E26D48B308C7C1C39CD3C3E686B35D9789EBE4A5" <thetoddluci0@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keeper-gui: init at 18.6.6
Date: Wed, 19 Aug 2026 15:43:51 +0000
Message-ID: <554345.patch.1ef11574c439@nixpkgs.nixlore.dev>
In-Reply-To: <554345@nixpkgs.nixlore.dev>
References: <554345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554345/commits/1ef11574c43942da58cdc554c9a52b6bd53910a2
X-GitHub-Login: TheToddLuci0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ke/keeper-gui/package.nix | 76 ++++++++++++++++++++++++++
 pkgs/by-name/ke/keeper-gui/update.sh   |  8 +++
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/by-name/ke/keeper-gui/package.nix
 create mode 100755 pkgs/by-name/ke/keeper-gui/update.sh

diff --git a/pkgs/by-name/ke/keeper-gui/package.nix b/pkgs/by-name/ke/keeper-gui/package.nix
new file mode 100644
index 000000000000..a71eaae09ed9
--- /dev/null
+++ b/pkgs/by-name/ke/keeper-gui/package.nix
@@ -0,0 +1,76 @@
+{
+  stdenv,
+  fetchzip,
+  lib,
+  dpkg,
+  autoPatchelfHook,
+  libsecret,
+  nss,
+  gtk3,
+  alsa-lib,
+  pcsclite,
+  libgbm,
+  libnotify,
+  libdrm,
+  gvfs,
+}:
+let
+  pname = "keeper-gui";
+  version = "18.6.6";
+in
+stdenv.mkDerivation rec {
+  inherit pname version;
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  # Only .deb and .rpm are provided (no .zip or .tgz/tar.gz). We use the deb here.
+  src = fetchzip {
+    url = "https://www.keepersecurity.com/desktop_electron/Linux/repo/deb/keeperpasswordmanager_${version}_amd64.deb";
+    hash = "sha256-AVPLvaIpYkyGnW6Yyrkavs45RsnPEllj+bTr5HJI8F0=";
+    nativeBuildInputs = [ dpkg ];
+  };
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    libsecret
+    gtk3
+    nss
+    libgbm
+    alsa-lib
+    pcsclite
+    libnotify
+    libdrm
+    gvfs
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp -R usr/share usr/lib $out/
+    # fix the path in the desktop file
+    substituteInPlace \
+      $out/share/applications/keeperpasswordmanager.desktop \
+      --replace /lib/ $out/lib/
+    ln -s $out/lib/keeperpasswordmanager/keeperpasswordmanager  $out/bin/keeperpasswordmanager
+    runHook postInstall
+  '';
+
+  meta = with lib; {
+    description = "Password manager with enteprise features";
+    # Yoinked from the .deb
+    longDescription = "Keeper is the world's #1 most downloaded password keeper and secure digital vault for protecting and managing your passwords and other secret information. Millions of people use Keeper to protect their most sensitive and private information.";
+    homepage = "https://www.keepersecurity.com/";
+    platforms = platforms.linux;
+    license = licenses.unfree;
+    maintainers = with maintainers; [
+      TheToddLuci0
+    ];
+    mainProgram = "keeperpasswordmanager";
+    sourceProvenance = [ sourceTypes.binaryNativeCode ];
+    downloadPage = "https://www.keepersecurity.com/download.html";
+  };
+
+}
diff --git a/pkgs/by-name/ke/keeper-gui/update.sh b/pkgs/by-name/ke/keeper-gui/update.sh
new file mode 100755
index 000000000000..9912eef72c5c
--- /dev/null
+++ b/pkgs/by-name/ke/keeper-gui/update.sh
@@ -0,0 +1,8 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p jq curl common-updater-scripts
+
+set -eu -o pipefail
+
+# Yes, I know the extension is .txt, but it's json. Take it up with keeper.
+version=$(curl -s "https://download.keepersecurity.com/desktop_electron/desktop_electron_version.txt" | jq '.version' -r )
+update-source-version keeper-gui "$version"
