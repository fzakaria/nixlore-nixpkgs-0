From: "Leonardo" <noreply@leoflo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] obdautodoctor: init at 5.1.8
Date: Tue, 17 Mar 2026 10:43:37 +0000
Message-ID: <500692.patch.224ac92e9aec@nixpkgs.nixlore.dev>
In-Reply-To: <500692@nixpkgs.nixlore.dev>
References: <500692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500692/commits/224ac92e9aec4debd0f8ecb9ec3d9f4cb5eeda3d
X-GitHub-Login: le0flo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obdautodoctor/package.nix | 70 +++++++++++++++++++++++
 1 file changed, 70 insertions(+)
 create mode 100644 pkgs/by-name/ob/obdautodoctor/package.nix

diff --git a/pkgs/by-name/ob/obdautodoctor/package.nix b/pkgs/by-name/ob/obdautodoctor/package.nix
new file mode 100644
index 000000000000..3a08b0141651
--- /dev/null
+++ b/pkgs/by-name/ob/obdautodoctor/package.nix
@@ -0,0 +1,70 @@
+{
+  stdenv,
+  lib,
+  fetchzip,
+  autoPatchelfHook,
+  copyDesktopItems,
+  makeDesktopItem,
+  kdePackages,
+  bluez,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "obdautodoctor";
+  version = "5.1.8";
+
+  src = fetchzip {
+    url = "https://cdn2.obdautodoctor.com/release/obd-auto-doctor_${finalAttrs.version}_amd64.tar.gz";
+    hash = "sha256-3qht1G2Qi+IhL/x9MMEAwM0exCav5iKtnZXTl6cwx3E=";
+  };
+
+  buildInputs = [
+    stdenv.cc.cc.lib
+    kdePackages.qtbase
+    bluez
+  ];
+
+  nativeBuildInputs = [
+    autoPatchelfHook
+    kdePackages.wrapQtAppsHook
+    copyDesktopItems
+  ];
+
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D obdautodoctor $out/bin/obdautodoctor
+    install -D obdautodoctor.png $out/share/icons/hicolor/128x128/apps/obdautodoctor.png
+
+    install -D license.txt $out/share/licenses/obdautodoctor/license.txt
+    install -D lgpl-3.0.txt $out/share/licenses/obdautodoctor/lgpl-3.0.txt
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "obdautodoctor";
+      desktopName = "OBD Auto Doctor";
+      comment = "OBD Car Diagnostics Software";
+      icon = "obdautodoctor";
+      exec = "obdautodoctor";
+      terminal = false;
+      categories = [
+        "Qt"
+        "Utility"
+      ];
+    })
+  ];
+
+  meta = {
+    description = "Diagnose problems, reset the Check Engine Light, and monitor your car's performance with ease";
+    homepage = "https://www.obdautodoctor.com/";
+    platforms = [ "x86_64-linux" ];
+    license = lib.licenses.unfree;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = with lib.maintainers; [ leoflo ];
+  };
+})
