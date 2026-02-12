From: "Samuel Rounce" <me@samuelrounce.co.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ugs-platform: init at 2.1.20
Date: Thu, 12 Feb 2026 19:43:55 +0000
Message-ID: <489897.patch.d4b4280cb745@nixpkgs.nixlore.dev>
In-Reply-To: <489897@nixpkgs.nixlore.dev>
References: <489897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489897/commits/d4b4280cb745328bf15c92ff0b6d9add10a81507
X-GitHub-Login: srounce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ug/ugs-platform/package.nix | 101 +++++++++++++++++++++++
 1 file changed, 101 insertions(+)
 create mode 100644 pkgs/by-name/ug/ugs-platform/package.nix

diff --git a/pkgs/by-name/ug/ugs-platform/package.nix b/pkgs/by-name/ug/ugs-platform/package.nix
new file mode 100644
index 000000000000..7e9a4e354006
--- /dev/null
+++ b/pkgs/by-name/ug/ugs-platform/package.nix
@@ -0,0 +1,101 @@
+{
+  stdenvNoCC,
+  fetchurl,
+  lib,
+  gtk3,
+  openjdk17,
+  makeWrapper,
+  makeDesktopItem,
+  copyDesktopItems,
+}:
+let
+  version = "2.1.20";
+
+  jdk = openjdk17.override {
+    enableJavaFX = true;
+  };
+
+  desktopItem = makeDesktopItem {
+    name = "ugs-platform";
+    desktopName = "Universal Gcode Sender (Platform)";
+    genericName = "G-code Sender";
+    comment = "Universal G-code Sender Platform UI";
+    exec = "ugs-platform";
+    icon = "ugsplatform";
+    categories = [
+      "Utility"
+      "Engineering"
+    ];
+    startupWMClass = "UGSPlatform";
+    terminal = false;
+  };
+
+  platforms = {
+    "x86_64-linux" = fetchurl {
+      url = "https://github.com/winder/Universal-G-Code-Sender/releases/download/v${version}/linux-x64-ugs-platform-app-${version}.tar.gz";
+      sha256 = "sha256-dcFrrC/TBEJ2a1LsT+hLjiExTurEWX4QXXLWs55Ao4M=";
+    };
+    "aarch64-linux" = fetchurl {
+      url = "https://github.com/winder/Universal-G-Code-Sender/releases/download/v${version}/linux-aarch64-ugs-platform-app-${version}.tar.gz";
+      sha256 = "sha256-x7zFu632m/HBfwf/z+znoJ05TPH7CmpFphuZvQAkgeg=";
+    };
+  };
+in
+stdenvNoCC.mkDerivation {
+  pname = "ugs-platform";
+  inherit version;
+
+  src = platforms.${stdenvNoCC.system};
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  dontConfigure = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p "$out/opt/ugs-platform"
+    cp -ar . "$out/opt/ugs-platform/"
+
+    # Drop bundled runtime (massive) — we use Nix JDK instead.
+    rm -rf "$out/opt/ugs-platform/jdk"
+
+    rm -rf "$out/opt/ugs-platform/"{java/docs,platform/docs}
+
+    # Ensure it uses our Java, not any assumptions in the launcher.
+    substituteInPlace "$out/opt/ugs-platform/bin/ugsplatform" \
+      --replace "JAVA_HOME=" "JAVA_HOME=${jdk}\n"
+
+    mkdir -p "$out/bin"
+    makeWrapper "$out/opt/ugs-platform/bin/ugsplatform" "$out/bin/ugs-platform" \
+      --set JAVA_HOME "${jdk}" \
+      --add-flags "--jdkhome ${jdk}" \
+      --prefix PATH : ${lib.makeBinPath [ jdk ]} \
+      --prefix XDG_DATA_DIRS : ${gtk3}/share/gsettings-schemas/${gtk3.name}
+
+    mkdir -p "$out/share/icons/hicolor/scalable/apps"
+    cp "$out/opt/ugs-platform/bin/icon.svg" \
+      "$out/share/icons/hicolor/scalable/apps/ugsplatform.svg"
+
+    runHook postInstall
+  '';
+
+  desktopItems = [ desktopItem ];
+
+  meta = with lib; {
+    description = "Cross-platform G-Code sender for GRBL, Smoothieware, TinyG and G2core";
+    homepage = "https://github.com/winder/Universal-G-Code-Sender";
+    maintainers = with maintainers; [ srounce ];
+    sourceProvenance = with sourceTypes; [ binaryBytecode ];
+    license = licenses.gpl3;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    mainProgram = "ugs-platform";
+  };
+}
