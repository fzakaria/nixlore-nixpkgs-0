From: "Uwe Schlifkowitz" <uwe.schlifkowitz@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stashcat: init at 6.37.1
Date: Wed, 14 Jan 2026 15:47:09 +0000
Message-ID: <480067.patch.695061d52d71@nixpkgs.nixlore.dev>
In-Reply-To: <480067@nixpkgs.nixlore.dev>
References: <480067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480067/commits/695061d52d71e03a8fb518d3b047a6b6b8c63e60
X-GitHub-Login: 365tuwe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stashcat/package.nix | 89 ++++++++++++++++++++++++++++
 pkgs/by-name/st/stashcat/update.py   | 43 ++++++++++++++
 2 files changed, 132 insertions(+)
 create mode 100644 pkgs/by-name/st/stashcat/package.nix
 create mode 100755 pkgs/by-name/st/stashcat/update.py

diff --git a/pkgs/by-name/st/stashcat/package.nix b/pkgs/by-name/st/stashcat/package.nix
new file mode 100644
index 000000000000..1c8d4d19eb03
--- /dev/null
+++ b/pkgs/by-name/st/stashcat/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  dpkg,
+  autoPatchelfHook,
+
+  # Required dependencies for autoPatchelfHook
+  gtk3,
+  libnotify,
+  nss,
+  libxscrnsaver,
+  libxtst,
+  xdg-utils,
+  at-spi2-atk,
+  libuuid,
+  libsecret,
+  libappindicator,
+  libgbm,
+  alsa-lib,
+  libGL,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+
+  pname = "stashcat";
+  version = "6.37.1";
+
+  src = fetchurl {
+    url = "http://deb.stashcat.com/repo01/dists/stashcat-dc/main/binary-amd64/stashcat-dc/${finalAttrs.pname}_${finalAttrs.version}_amd64.deb";
+    hash = "sha256-nBBcG78No98TxTqFpZ01ydEyBUoBIw11Z9d+kzSL6ic=";
+  };
+
+  nativeBuildInputs = [
+    dpkg
+    autoPatchelfHook
+  ];
+
+  buildInputs = [
+    gtk3
+    libnotify
+    nss
+    libxscrnsaver
+    libxtst
+    xdg-utils
+    at-spi2-atk
+    libuuid
+    libsecret
+    libappindicator
+    libgbm
+    alsa-lib
+    libGL
+  ];
+
+  unpackPhase = ''
+    runHook preUnpack
+    dpkg-deb --fsys-tarfile $src | tar --extract
+    runHook postUnpack
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{share,opt,bin}
+    cp -r usr/share/* $out/share/
+    cp -r opt/* $out/opt/
+
+    ln -s $out/opt/Stashcat/stashcat $out/bin/stashcat
+
+    substituteInPlace $out/share/applications/stashcat.desktop \
+      --replace-fail "Exec=/opt/Stashcat/stashcat %U" "Exec=$out/opt/Stashcat/stashcat %U"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = ./update.py;
+
+  meta = {
+    description = "Stashcat Desktop Messenger";
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    homepage = "https://stashcat.com/";
+    mainProgram = "stashcat";
+    maintainers = with lib.maintainers; [
+      _365tuwe
+    ];
+    platforms = [ "x86_64-linux" ];
+  };
+})
diff --git a/pkgs/by-name/st/stashcat/update.py b/pkgs/by-name/st/stashcat/update.py
new file mode 100755
index 000000000000..45463c1dff8d
--- /dev/null
+++ b/pkgs/by-name/st/stashcat/update.py
@@ -0,0 +1,43 @@
+#! /usr/bin/env nix-shell
+#! nix-shell -i python3 -p python3Packages.packaging python3Packages.python-debian common-updater-scripts
+
+import os
+from collections import OrderedDict
+from os.path import abspath, dirname
+from urllib import request
+
+from debian.deb822 import Packages
+from debian.debian_support import Version
+
+def packages():
+    packages_url = "http://deb.stashcat.com/repo01/dists/stashcat-dc/main/binary-amd64/Packages"
+    handle = request.urlopen(packages_url)
+    return handle
+
+
+def latest_packages(packages: bytes):
+    latest_packages: OrderedDict[str, Packages] = {}
+    for package in Packages.iter_paragraphs(packages, use_apt_pkg=False):
+        name: str = package["Package"]
+        if not name.startswith("stashcat"):
+            continue
+        channel = "stable" # It's the only channel
+        if channel not in latest_packages:
+            latest_packages[channel] = package
+        else:
+            old_package = latest_packages[channel]
+            if old_package.get_version() < package.get_version():  # type: ignore
+                latest_packages[channel] = package
+    return OrderedDict(sorted(latest_packages.items(), key=lambda x: x[0]))
+
+
+def write_expression():
+    latest = latest_packages(packages())
+    version = Version.re_valid_version.match(latest["stable"]["Version"]).group(
+        "upstream_version"
+    )
+    #print(f'update-source-version stashcat "{version}"')
+    os.system(f'update-source-version stashcat "{version}"')
+
+
+write_expression()
