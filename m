From: "pslind17" <peytonjslind@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] ugs-platfrom: init at 2.1.18
Date: Tue, 06 Jan 2026 06:00:54 +0000
Message-ID: <477364.patch.3e192b7d7b22@nixpkgs.nixlore.dev>
In-Reply-To: <477364@nixpkgs.nixlore.dev>
References: <477364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477364/commits/3e192b7d7b22dcd4b49aa004b188f59ed17c9b69
X-GitHub-Login: pslind17
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/winder/Universal-G-Code-Sender/releases/tag/v2.1.18
---
 pkgs/by-name/ug/ugs-platform/package.nix | 75 ++++++++++++++++++++++++
 1 file changed, 75 insertions(+)
 create mode 100644 pkgs/by-name/ug/ugs-platform/package.nix

diff --git a/pkgs/by-name/ug/ugs-platform/package.nix b/pkgs/by-name/ug/ugs-platform/package.nix
new file mode 100644
index 000000000000..059ab6f64fd6
--- /dev/null
+++ b/pkgs/by-name/ug/ugs-platform/package.nix
@@ -0,0 +1,75 @@
+{
+  stdenv,
+  lib,
+  copyDesktopItems,
+  makeDesktopItem,
+  makeWrapper,
+  jre,
+  fetchzip,
+}:
+let
+  desktopItem = makeDesktopItem {
+    name = "ugs-platform";
+    exec = "ugs-platform";
+    comment = "The next generation platform-based interface. A G-Code sender for GRBL, Smoothieware, TinyG and G2core";
+    desktopName = "Universal-G-Code-Sender-Platform";
+    categories = [ "Utilities" ];
+  };
+
+in
+stdenv.mkDerivation rec {
+  pname = "ugs-platform";
+  version = "2.1.18";
+
+  src = fetchzip {
+    url = "https://github.com/winder/Universal-G-Code-Sender/releases/download/v${version}/linux-x64-ugs-platform-app-${version}.tar.gz";
+    hash = "sha256-oIMD9Ey2LcrzeRpBliMbyfpSW0aopfFVACZDTqRNqOg=";
+  };
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    makeWrapper
+  ];
+
+  buildInputs = [ jre ];
+
+  installPhase = ''
+    runHook preInstall
+
+    # If there's a fat JAR, install it; otherwise install NetBeans app layout
+    jar=$(find ${src} -name 'UniversalGcodeSender.jar' -print -quit || true)
+    if [ -n "$jar" ]; then
+      mkdir -p $out/share/ugs
+      install -Dm644 "$jar" "$out/share/ugs/UniversalGcodeSender.jar"
+
+      makeWrapper ${jre}/bin/java $out/bin/ugs \
+        --prefix PATH : ${lib.makeBinPath [ jre ]} \
+        --add-flags "-jar $out/share/ugs/UniversalGcodeSender.jar"
+    else
+      # NetBeans platform app: copy full source layout and wrap the platform launcher
+      mkdir -p $out/share/ugs
+      # Copy source excluding bundled JDK so we don't ship foreign dynamic executables
+      (cd ${src} && tar --exclude='./jdk' -cf - .) | (cd $out/share/ugs && tar -xf -)
+      chmod -R a+rX $out/share/ugs
+
+      # Wrap the platform launcher so it uses the supplied jre
+      makeWrapper $out/share/ugs/bin/ugsplatform $out/bin/ugs \
+        --prefix PATH : ${lib.makeBinPath [ jre ]} \
+        --add-flags "--jdkhome ${jre}"
+    fi
+
+    runHook postInstall
+  '';
+
+  desktopItems = [ desktopItem ];
+
+  meta = {
+    description = "The next generation platform-based interface. A G-Code sender for GRBL, Smoothieware, TinyG and G2core";
+    homepage = "https://github.com/winder/Universal-G-Code-Sender";
+    maintainers = with lib.maintainers; [ pslind17 ];
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.linux;
+    mainProgram = "ugs-platform";
+  };
+}
\ No newline at end of file
