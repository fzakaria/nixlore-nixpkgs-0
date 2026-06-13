From: "Rine Amakawa" <Misaka13514@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] charles: 5.2.1 -> 5.2.2
Date: Sat, 13 Jun 2026 06:07:34 +0000
Message-ID: <531249.patch.de3bb86e35ae@nixpkgs.nixlore.dev>
In-Reply-To: <531249@nixpkgs.nixlore.dev>
References: <531249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531249/commits/de3bb86e35ae9245de279fd59ed888fb7eaec773
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/charles/default.nix            | 172 ++++++++++--------
 .../networking/charles/sources.json           |  57 ++++++
 .../applications/networking/charles/update.sh |  55 ++++++
 3 files changed, 205 insertions(+), 79 deletions(-)
 create mode 100644 pkgs/applications/networking/charles/sources.json
 create mode 100755 pkgs/applications/networking/charles/update.sh

diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
index 944787fef4e6..84e6ff3de4fa 100644
--- a/pkgs/applications/networking/charles/default.nix
+++ b/pkgs/applications/networking/charles/default.nix
@@ -4,6 +4,10 @@
   makeWrapper,
   makeDesktopItem,
   fetchurl,
+  undmg,
+  glib,
+  gsettings-desktop-schemas,
+  dconf,
   jdk25,
   jdk11,
   jdk8,
@@ -14,13 +18,17 @@ let
   generic =
     {
       version,
-      hash,
-      platform ? "",
+      sources,
       jdk,
       updateScript ? null,
+      mainProgram ? "charles",
       ...
-    }@attrs:
+    }:
     let
+      srcData =
+        sources.${stdenv.hostPlatform.system}
+          or (throw "Unsupported system: ${stdenv.hostPlatform.system} for Charles ${version}. Supported systems are: ${lib.concatStringsSep ", " (builtins.attrNames sources)}");
+
       desktopItem = makeDesktopItem {
         categories = [
           "Network"
@@ -29,7 +37,7 @@ let
           "Java"
         ];
         desktopName = "Charles";
-        exec = "charles %F";
+        exec = "${mainProgram} %F";
         genericName = "Web Debugging Proxy";
         icon = "charles-proxy" + lib.optionalString (lib.versionAtLeast version "5.0") "5";
         mimeTypes = [
@@ -50,50 +58,69 @@ let
       inherit version;
 
       src = fetchurl {
-        url = "https://www.charlesproxy.com/assets/release/${version}/charles-proxy-${version}${platform}.tar.gz";
+        inherit (srcData) url hash;
         curlOptsList = [
           "--user-agent"
           "Mozilla/5.0"
         ]; # HTTP 104 otherwise
-        inherit hash;
       };
 
-      nativeBuildInputs = [ makeWrapper ];
-
-      installPhase = ''
-        runHook preInstall
-
-        makeWrapper ${jdk}/bin/java $out/bin/charles \
-          --add-flags "-Xmx1024M -Dcharles.config='~/.charles.config' ${lib.optionalString (lib.versionOlder version "5.0") "-jar $out/share/java/charles.jar"} ${lib.optionalString (lib.versionAtLeast version "5.0") "-XX:+UseZGC -Djava.library.path='$out/share/java' --add-opens java.base/sun.security.ssl=com.charlesproxy --add-opens java.desktop/java.awt.event=com.charlesproxy --add-opens java.base/java.io=com.charlesproxy --add-modules com.jthemedetector,com.formdev.flatlaf --module-path '$out/share/java' -m com.charlesproxy"}"
-
-        for fn in lib/*.jar; do
-          install -D -m644 $fn $out/share/java/$(basename $fn)
-        done
-
-        mkdir -p $out/share/applications
-        ln -s ${desktopItem}/share/applications/* $out/share/applications/
-
-        ${
-          if lib.versionOlder version "4.0" then
-            ''
-              for size in 16 32 48 64 128 256 512; do
-                install -Dm644 icon/charles_icon$size.png $out/share/icons/hicolor/''${size}x''${size}/apps/charles-proxy.png
-              done
-              install -Dm644 icon/charles_icon.svg $out/share/icons/hicolor/scalable/apps/charles-proxy.svg
-            ''
-          else
-            ''
-              mkdir -p $out/share/icons
-              cp -r icon $out/share/icons/hicolor
-              if [ -d "etc/mime" ]; then
-                mkdir -p $out/share/mime/packages
-                cp etc/mime/*.xml $out/share/mime/packages/
-              fi
-            ''
-        }
-
-        runHook postInstall
-      '';
+      nativeBuildInputs = [ makeWrapper ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ undmg ];
+
+      sourceRoot = if stdenv.hostPlatform.isDarwin then "." else null;
+
+      installPhase =
+        if stdenv.hostPlatform.isDarwin then
+          ''
+            runHook preInstall
+
+            mkdir -p $out/Applications $out/bin
+            cp -R Charles.app $out/Applications/
+
+            makeWrapper "$out/Applications/Charles.app/Contents/MacOS/Charles" "$out/bin/${mainProgram}"
+
+            runHook postInstall
+          ''
+        else
+          ''
+            runHook preInstall
+
+            makeWrapper ${jdk}/bin/java $out/bin/${mainProgram} \
+              --add-flags "-Xmx1024M -Dcharles.config='~/.charles.config' ${lib.optionalString (lib.versionOlder version "5.0") "-jar $out/share/java/charles.jar"} ${lib.optionalString (lib.versionAtLeast version "5.0") "-XX:+UseZGC -Djava.library.path='$out/share/java' --add-opens java.base/sun.security.ssl=com.charlesproxy --add-opens java.desktop/java.awt.event=com.charlesproxy --add-opens java.base/java.io=com.charlesproxy --add-modules com.jthemedetector,com.formdev.flatlaf --module-path '$out/share/java' -m com.charlesproxy"}" \
+              ${lib.optionalString (lib.versionAtLeast version "5.0") ''
+                --prefix PATH : ${lib.makeBinPath [ glib ]} \
+                --prefix XDG_DATA_DIRS : ${glib.getSchemaDataDirPath gsettings-desktop-schemas} \
+                --prefix GIO_EXTRA_MODULES : ${lib.getLib dconf}/lib/gio/modules
+              ''}
+
+            for fn in lib/*.jar; do
+              install -D -m644 $fn $out/share/java/$(basename $fn)
+            done
+
+            mkdir -p $out/share/applications
+            ln -s ${desktopItem}/share/applications/* $out/share/applications/
+
+            ${
+              if lib.versionOlder version "4.0" then
+                ''
+                  for size in 16 32 48 64 128 256 512; do
+                    install -Dm644 icon/charles_icon$size.png $out/share/icons/hicolor/''${size}x''${size}/apps/charles-proxy.png
+                  done
+                  install -Dm644 icon/charles_icon.svg $out/share/icons/hicolor/scalable/apps/charles-proxy.svg
+                ''
+              else
+                ''
+                  mkdir -p $out/share/icons
+                  cp -r icon $out/share/icons/hicolor
+                  if [ -d "etc/mime" ]; then
+                    mkdir -p $out/share/mime/packages
+                    cp etc/mime/*.xml $out/share/mime/packages/
+                  fi
+                ''
+            }
+
+            runHook postInstall
+          '';
 
       meta = {
         description = "Web Debugging Proxy";
@@ -103,48 +130,35 @@ let
           kashw2
           Misaka13514
         ];
-        sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+        sourceProvenance = with lib.sourceTypes; [
+          binaryBytecode
+          binaryNativeCode
+        ];
         license = lib.licenses.unfree;
-        platforms = lib.platforms.unix;
+        inherit mainProgram;
+        platforms = builtins.attrNames sources;
       };
       passthru.updateScript = updateScript;
     };
 
 in
+let
+  sourcesData = lib.importJSON ./sources.json;
+in
 {
-  charles5 = (
-    generic {
-      version = "5.2.1";
-      hash = "sha256-li08tpPDumfXnjeVkkNdO7kRhxqyrGIaWCWU2rV1fu8=";
-      platform = "_x86_64";
-      jdk = jdk25;
-
-      updateScript = writeScript "update-charles" ''
-        #!/usr/bin/env nix-shell
-        #!nix-shell -i bash -p curl gnugrep common-updater-scripts
-
-        set -eu -o pipefail
-
-        version=$(curl -A "Mozilla/5.0" -s https://www.charlesproxy.com/download/ | grep -oP 'Version \K[0-9.]+' | head -n1)
-
-        update-source-version charles5 "$version"
-      '';
-    }
-  );
-  charles4 = (
-    generic {
-      version = "4.6.8";
-      hash = "sha256-AaS+zmQTWsGoLEhyGHA/UojmctE7IV0N9fnygNhEPls=";
-      platform = "_amd64";
-      jdk = jdk11;
-    }
-  );
-  charles3 = (
-    generic {
-      version = "3.12.3";
-      hash = "sha256-Wotxzf6kutYv1F6q71eJVojVJsATJ81war/w4K1A848=";
-      jdk = jdk8.jre;
-      mainProgram = "charles";
-    }
-  );
+  charles5 = generic {
+    inherit (sourcesData.charles5) version sources;
+    jdk = jdk25;
+    updateScript = ./update.sh;
+  };
+
+  charles4 = generic {
+    inherit (sourcesData.charles4) version sources;
+    jdk = jdk11;
+  };
+
+  charles3 = generic {
+    inherit (sourcesData.charles3) version sources;
+    jdk = jdk8.jre;
+  };
 }
diff --git a/pkgs/applications/networking/charles/sources.json b/pkgs/applications/networking/charles/sources.json
new file mode 100644
index 000000000000..3690661fcfc2
--- /dev/null
+++ b/pkgs/applications/networking/charles/sources.json
@@ -0,0 +1,57 @@
+{
+  "charles5": {
+    "version": "5.2.2",
+    "sources": {
+      "x86_64-linux": {
+        "url": "https://www.charlesproxy.com/assets/release/5.2.2/charles-proxy-5.2.2_x86_64.tar.gz",
+        "hash": "sha256-oj6yCojocVHUzia8Hy+D36r8OB+cESUYHfAqMIniUok="
+      },
+      "aarch64-linux": {
+        "url": "https://www.charlesproxy.com/assets/release/5.2.2/charles-proxy-5.2.2_aarch64.tar.gz",
+        "hash": "sha256-d3+s6+p/oRFPKj11opZSNWQjHns5Lm+Zb2zlhLzMc1I="
+      },
+      "x86_64-darwin": {
+        "url": "https://www.charlesproxy.com/assets/release/5.2.2/charles-proxy-5.2.2.dmg",
+        "hash": "sha256-Vg4Qwxuy5oC5udrfD7ZkUCib0itKaLysWhOozOUtnwU="
+      },
+      "aarch64-darwin": {
+        "url": "https://www.charlesproxy.com/assets/release/5.2.2/charles-proxy-5.2.2.dmg",
+        "hash": "sha256-Vg4Qwxuy5oC5udrfD7ZkUCib0itKaLysWhOozOUtnwU="
+      }
+    }
+  },
+  "charles4": {
+    "version": "4.6.8",
+    "sources": {
+      "x86_64-linux": {
+        "url": "https://www.charlesproxy.com/assets/release/4.6.8/charles-proxy-4.6.8_amd64.tar.gz",
+        "hash": "sha256-AaS+zmQTWsGoLEhyGHA/UojmctE7IV0N9fnygNhEPls="
+      },
+      "x86_64-darwin": {
+        "url": "https://www.charlesproxy.com/assets/release/4.6.8/charles-proxy-4.6.8.dmg",
+        "hash": "sha256-chXXj9csIBGRT1Za+hiEm1iFWIc1zgDFuFw09bVxH1Y="
+      },
+      "aarch64-darwin": {
+        "url": "https://www.charlesproxy.com/assets/release/4.6.8/charles-proxy-4.6.8.dmg",
+        "hash": "sha256-chXXj9csIBGRT1Za+hiEm1iFWIc1zgDFuFw09bVxH1Y="
+      }
+    }
+  },
+  "charles3": {
+    "version": "3.12.3",
+    "sources": {
+      "x86_64-linux": {
+        "url": "https://www.charlesproxy.com/assets/release/3.12.3/charles-proxy-3.12.3.tar.gz",
+        "hash": "sha256-Wotxzf6kutYv1F6q71eJVojVJsATJ81war/w4K1A848="
+      },
+      "x86_64-darwin": {
+        "url": "https://www.charlesproxy.com/assets/release/3.12.3/charles-proxy-3.12.3.dmg",
+        "hash": "sha256-chByBPsWkY7VkLk8AJs7VCG9r0JTgfGlxVQkIyDqDKc="
+      },
+      "aarch64-darwin": {
+        "url": "https://www.charlesproxy.com/assets/release/3.12.3/charles-proxy-3.12.3.dmg",
+        "hash": "sha256-chByBPsWkY7VkLk8AJs7VCG9r0JTgfGlxVQkIyDqDKc="
+      }
+    }
+  }
+}
diff --git a/pkgs/applications/networking/charles/update.sh b/pkgs/applications/networking/charles/update.sh
new file mode 100755
index 000000000000..4670a96b5b96
--- /dev/null
+++ b/pkgs/applications/networking/charles/update.sh
@@ -0,0 +1,55 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl jq nix coreutils
+
+set -eu -o pipefail
+
+SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
+SOURCES_FILE="$SCRIPT_DIR/sources.json"
+
+if [[ $# -ge 1 ]]; then
+  version="$1"
+else
+  version=$(curl -A "Mozilla/5.0" -s https://www.charlesproxy.com/download/ | sed -n 's/.*Version \([0-9.]*\).*/\1/p' | head -n1)
+fi
+
+current_version=$(jq -r '.charles5.version' "$SOURCES_FILE" 2>/dev/null || echo "")
+
+if [[ "$current_version" == "$version" && $# -eq 0 ]]; then
+  echo "Charles 5 is already up to date: $version"
+  exit 0
+fi
+
+echo "Updating Charles 5 from $current_version to $version..."
+
+linux_x86_url="https://www.charlesproxy.com/assets/release/${version}/charles-proxy-${version}_x86_64.tar.gz"
+linux_arm_url="https://www.charlesproxy.com/assets/release/${version}/charles-proxy-${version}_aarch64.tar.gz"
+darwin_url="https://www.charlesproxy.com/assets/release/${version}/charles-proxy-${version}.dmg"
+
+echo "Prefetching x86_64-linux..."
+linux_x86_hash=$(nix store prefetch-file --json "$linux_x86_url" | jq -r .hash)
+
+echo "Prefetching aarch64-linux..."
+linux_arm_hash=$(nix store prefetch-file --json "$linux_arm_url" | jq -r .hash)
+
+echo "Prefetching darwin (x86_64 / aarch64)..."
+darwin_hash=$(nix store prefetch-file --json "$darwin_url" | jq -r .hash)
+
+tmp_file=$(mktemp)
+jq \
+  --arg version "$version" \
+  --arg lx_url "$linux_x86_url" --arg lx_hash "$linux_x86_hash" \
+  --arg la_url "$linux_arm_url" --arg la_hash "$linux_arm_hash" \
+  --arg d_url "$darwin_url" --arg d_hash "$darwin_hash" \
+  '.charles5 = {
+    version: $version,
+    sources: {
+      "x86_64-linux": { url: $lx_url, hash: $lx_hash },
+      "aarch64-linux": { url: $la_url, hash: $la_hash },
+      "x86_64-darwin": { url: $d_url, hash: $d_hash },
+      "aarch64-darwin": { url: $d_url, hash: $d_hash }
+    }
+  }' "$SOURCES_FILE" > "$tmp_file"
+
+mv "$tmp_file" "$SOURCES_FILE"
+
+echo "Updated $SOURCES_FILE (charles5: $version) successfully."
