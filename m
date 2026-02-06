From: "Nivayu" <nivalux@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linphonePackages.linphone-desktop-bin: init at 6.1.2
Date: Fri, 06 Feb 2026 11:17:39 +0000
Message-ID: <487595.patch.ebe591f60e10@nixpkgs.nixlore.dev>
In-Reply-To: <487595@nixpkgs.nixlore.dev>
References: <487595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487595/commits/ebe591f60e10179649fbf43834a4c34a59528232
X-GitHub-Login: Nivalux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linphone/linphone-desktop-bin/default.nix | 58 +++++++++++++++++++
 .../linphone/linphone-desktop-bin/update.sh   | 14 +++++
 2 files changed, 72 insertions(+)
 create mode 100644 pkgs/applications/networking/instant-messengers/linphone/linphone-desktop-bin/default.nix
 create mode 100755 pkgs/applications/networking/instant-messengers/linphone/linphone-desktop-bin/update.sh

diff --git a/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop-bin/default.nix b/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop-bin/default.nix
new file mode 100644
index 000000000000..08685fdb9558
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop-bin/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+  testers,
+  xvfb-run,
+  dbus,
+}:
+let
+  pname = "linphone-desktop-bin";
+  version = "6.1.2";
+
+  src = fetchurl {
+    url = "https://download.linphone.org/releases/linux/app/Linphone-${version}-x86_64.AppImage";
+    hash = "sha256-k9eizLZBVNKFaIOIWun9gN6mWQgbvqD6lW5PEBSetOQ=";
+  };
+
+  self = appimageTools.wrapType2 {
+    inherit pname version src;
+
+    extraInstallCommands =
+      let
+        appimageContents = appimageTools.extract { inherit pname version src; };
+      in
+      ''
+        install -m 444 -D ${appimageContents}/usr/share/applications/linphone.desktop $out/share/applications/${pname}.desktop
+        substituteInPlace $out/share/applications/${pname}.desktop \
+          --replace-fail "Name=Linphone" "Name=Linphone (AppImage)" \
+          --replace-fail "Exec=linphone" "Exec=${pname}"
+
+        install -m 444 -D ${appimageContents}/usr/share/icons/hicolor/scalable/apps/linphone.svg \
+          $out/share/icons/hicolor/scalable/apps/linphone.svg
+      '';
+
+    passthru = {
+      updateScript = ./update.sh;
+      tests.version = testers.testVersion {
+        package = self;
+        command = ''
+          export PATH=${lib.makeBinPath [ dbus ]}:$PATH
+          export HOME=$TMPDIR
+          ${xvfb-run}/bin/xvfb-run dbus-run-session --config-file=${dbus}/share/dbus-1/session.conf -- ${pname} -v
+        '';
+        version = lib.head (lib.splitString "-" version);
+      };
+    };
+
+    meta = {
+      description = "Official Linphone desktop application (AppImage binary)";
+      homepage = "https://www.linphone.org/";
+      license = lib.licenses.gpl3Plus;
+      platforms = [ "x86_64-linux" ];
+      maintainers = with lib.maintainers; [ nivalux ];
+      mainProgram = "linphone-desktop-bin";
+    };
+  };
+in
+self
diff --git a/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop-bin/update.sh b/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop-bin/update.sh
new file mode 100755
index 000000000000..fd1e4efa6f8e
--- /dev/null
+++ b/pkgs/applications/networking/instant-messengers/linphone/linphone-desktop-bin/update.sh
@@ -0,0 +1,14 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl common-updater-scripts
+
+set -euo pipefail
+
+URL="https://download.linphone.org/releases/linux/app/"
+version=$(curl -s "$URL" | grep -oP 'Linphone-\K\d+\.\d+\.\d+(?=-x86_64\.AppImage)' | sort -V | tail -n 1)
+
+if [[ -z "$version" ]]; then
+  echo "Error: version not found"
+  exit 1
+fi
+
+update-source-version linphonePackages.linphone-desktop-bin "$version"
