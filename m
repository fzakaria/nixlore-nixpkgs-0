From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] typora: init darwin at 1.12.4; refactor
Date: Sun, 01 Feb 2026 07:41:27 +0000
Message-ID: <485860.patch.0a08d0563d63@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860/commits/0a08d0563d63716b591c72af1a9761b011834042
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typora/package.nix | 238 +++++++++++++----------------
 pkgs/by-name/ty/typora/update.sh   |  11 +-
 2 files changed, 116 insertions(+), 133 deletions(-)

diff --git a/pkgs/by-name/ty/typora/package.nix b/pkgs/by-name/ty/typora/package.nix
index 9fc4f0484ce2..b42bd1110850 100644
--- a/pkgs/by-name/ty/typora/package.nix
+++ b/pkgs/by-name/ty/typora/package.nix
@@ -1,160 +1,140 @@
 {
+  lib,
   stdenv,
   fetchurl,
+  undmg,
   dpkg,
-  lib,
-  glib,
+  autoPatchelfHook,
+  makeShellWrapper,
+  # dependencies
+  alsa-lib,
   nss,
-  nspr,
+  gtk3,
+  libgbm,
+  libGL,
+  # runtime dependencies
   cups,
   dbus,
-  libdrm,
-  gtk3,
   pango,
-  cairo,
-  libxkbcommon,
-  libgbm,
-  expat,
-  alsa-lib,
-  buildFHSEnv,
-  writeTextFile,
 }:
 
 let
   pname = "typora";
   version = "1.12.4";
 
-  src =
-    fetchurl
-      {
-        x86_64-linux = {
-          urls = [
-            "https://download.typora.io/linux/typora_${version}_amd64.deb"
-            "https://downloads.typoraio.cn/linux/typora_${version}_amd64.deb"
-          ];
-          hash = "sha256-P3wgzMVcyvmXM/w24kPgYGOfSaAh+SFzgeoJoasEmH8=";
-        };
-        aarch64-linux = {
-          urls = [
-            "https://download.typora.io/linux/typora_${version}_arm64.deb"
-            "https://downloads.typoraio.cn/linux/typora_${version}_arm64.deb"
-          ];
-          hash = "sha256-tQFCppOeeWJK8ovf71LPJRVteOJ8XbbNojhV4QLmVJ0=";
-        };
-      }
-      .${stdenv.hostPlatform.system} or (throw "unsupported system ${stdenv.hostPlatform.system}");
-
-  typoraBase = stdenv.mkDerivation {
-    inherit pname version src;
-
-    nativeBuildInputs = [ dpkg ];
-
-    dontConfigure = true;
-    dontBuild = true;
-
-    installPhase = ''
-      runHook preInstall
+  passthru = {
+    sources = {
+      x86_64-linux = fetchurl {
+        urls = [
+          "https://download.typora.io/linux/typora_${version}_amd64.deb"
+          "https://downloads.typoraio.cn/linux/typora_${version}_amd64.deb"
+        ];
+        hash = "sha256-P3wgzMVcyvmXM/w24kPgYGOfSaAh+SFzgeoJoasEmH8=";
+      };
+      aarch64-linux = fetchurl {
+        urls = [
+          "https://download.typora.io/linux/typora_${version}_arm64.deb"
+          "https://downloads.typoraio.cn/linux/typora_${version}_arm64.deb"
+        ];
+        hash = "sha256-tQFCppOeeWJK8ovf71LPJRVteOJ8XbbNojhV4QLmVJ0=";
+      };
+      aarch64-darwin = fetchurl {
+        urls = [
+          "https://download.typora.io/mac/Typora-${version}.dmg"
+          "https://downloads.typoraio.cn/mac/Typora-${version}.dmg"
+        ];
+        hash = "sha256-XPaMUHmIz+pjT/JQVV9ddNpTWtBDLjyoi5W1Qz9gBAo=";
+      };
+    };
+    updateScript = ./update.sh;
+  };
 
-      mkdir -p $out/bin $out/share
-      mv usr/share $out
-      ln -s $out/share/typora/Typora $out/bin/Typora
+  src =
+    passthru.sources.${stdenv.hostPlatform.system}
+      or (throw "unsupported system ${stdenv.hostPlatform.system}");
 
-      runHook postInstall
-    '';
+  meta = {
+    description = "A minimal Markdown editor and reader.";
+    homepage = "https://typora.io/";
+    changelog = "https://typora.io/releases/all";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      npulidomateo
+      chillcicada
+    ];
+    platforms = builtins.attrNames passthru.sources;
+  }
+  // lib.optionalAttrs stdenv.hostPlatform.isLinux {
+    mainProgram = "typora";
   };
 
-  typoraFHS = buildFHSEnv {
-    pname = "typora-fhs";
-    inherit version;
-    targetPkgs =
-      pkgs:
-      (with pkgs; [
-        typoraBase
-        udev
-        alsa-lib
-        glib
-        nss
-        nspr
-        atk
-        cups
-        dbus
-        gtk3
-        libdrm
-        pango
-        cairo
-        libgbm
-        libGL
-        expat
-        libxkbcommon
-        libx11
-        libxcursor
-        libxrandr
-        libxcomposite
-        libxdamage
-        libxext
-        libxfixes
-        libxcb
-      ]);
-    runScript = ''
-      Typora "$@"
-    '';
-  };
+in
 
-  launchScript = writeTextFile {
-    name = "typora-launcher";
-    executable = true;
-    text = ''
-      #!${stdenv.shell}
+if stdenv.hostPlatform.isDarwin then
+  stdenv.mkDerivation {
+    inherit
+      pname
+      version
+      src
+      passthru
+      meta
+      ;
 
-      # Configuration directory setup
-      XDG_CONFIG_HOME=''${XDG_CONFIG_HOME:-~/.config}
-      TYPORA_CONFIG_DIR="$XDG_CONFIG_HOME/Typora"
-      TYPORA_DICT_DIR="$TYPORA_CONFIG_DIR/typora-dictionaries"
+    nativeBuildInputs = [ undmg ];
+    sourceRoot = ".";
 
-      # Create config directories with proper permissions
-      mkdir -p "$TYPORA_DICT_DIR"
-      chmod 755 "$TYPORA_CONFIG_DIR"
-      chmod 755 "$TYPORA_DICT_DIR"
+    installPhase = ''
+      runHook preInstall
 
-      # Read user flags if they exist
-      if [ -f "$XDG_CONFIG_HOME/typora-flags.conf" ]; then
-        TYPORA_USER_FLAGS="$(sed 's/#.*//' "$XDG_CONFIG_HOME/typora-flags.conf" | tr '\n' ' ')"
-      fi
+      mkdir -p $out/Applications
+      cp -a Typora.app $out/Applications
 
-      exec ${typoraFHS}/bin/typora-fhs "$@" $TYPORA_USER_FLAGS
+      runHook postInstall
     '';
-  };
+  }
+else
+
+  stdenv.mkDerivation {
+    inherit
+      pname
+      version
+      src
+      passthru
+      meta
+      ;
+
+    nativeBuildInputs = [
+      dpkg
+      autoPatchelfHook
+      makeShellWrapper
+    ];
 
-in
-stdenv.mkDerivation {
-  inherit pname version src;
+    buildInputs = [
+      alsa-lib
+      nss
+      gtk3
+      libgbm
+    ];
 
-  dontUnpack = true;
-  dontConfigure = true;
-  dontBuild = true;
+    runtimeDependencies = map lib.getLib [
+      cups
+      dbus
+      pango
+    ];
 
-  installPhase = ''
-    runHook preInstall
+    installPhase = ''
+      runHook preInstall
 
-    mkdir -p $out/bin
-    ln -s ${launchScript} $out/bin/typora
-    ln -s ${typoraBase}/share/ $out
+      mkdir -p $out/{bin,share,opt}
 
-    runHook postInstall
-  '';
+      cp -r usr/share/typora $out/opt
+      cp -r usr/share/{applications,icons} $out/share
 
-  passthru.updateScript = ./update.sh;
+      sed -i '/Change Log/d' "$out/share/applications/typora.desktop"
 
-  meta = {
-    description = "A minimal Markdown editor and reader.";
-    homepage = "https://typora.io/";
-    changelog = "https://typora.io/releases/all";
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [
-      npulidomateo
-      chillcicada
-    ];
-    platforms = [ "x86_64-linux" ];
-    mainProgram = "typora";
-  };
-}
+      makeShellWrapper $out/opt/typora/Typora $out/bin/typora \
+        --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath [ libGL ]}"
+
+      runHook postInstall
+    '';
+  }
diff --git a/pkgs/by-name/ty/typora/update.sh b/pkgs/by-name/ty/typora/update.sh
index 21f2c63395c8..3b1788cd7c2e 100755
--- a/pkgs/by-name/ty/typora/update.sh
+++ b/pkgs/by-name/ty/typora/update.sh
@@ -5,8 +5,11 @@ set -euo pipefail
 
 version=$(curl -s "https://typora.io/#linux" | sed -E -n 's/.*typora_([0-9.]+)_amd64.*/\1/p')
 
-amd64_hash=$(nix-hash --type sha256 --to-sri $(nix-prefetch-url https://download.typora.io/linux/typora_${version}_amd64.deb))
-update-source-version typora $version $amd64_hash --system=x86_64-linux --ignore-same-version
+linux_amd64_hash=$(nix-hash --type sha256 --to-sri $(nix-prefetch-url https://download.typora.io/linux/typora_${version}_amd64.deb))
+update-source-version typora $version $linux_amd64_hash --system=x86_64-linux --ignore-same-version
 
-arm64_hash=$(nix-hash --type sha256 --to-sri $(nix-prefetch-url https://download.typora.io/linux/typora_${version}_arm64.deb))
-update-source-version typora $version $arm64_hash --system=aarch64-linux --ignore-same-version
+linux_arm64_hash=$(nix-hash --type sha256 --to-sri $(nix-prefetch-url https://download.typora.io/linux/typora_${version}_arm64.deb))
+update-source-version typora $version $linux_arm64_hash --system=aarch64-linux --ignore-same-version
+
+darwin_arm64_hash=$(nix-hash --type sha256 --to-sri $(nix-prefetch-url https://download.typora.io/mac/Typora-${version}.dmg))
+update-source-version typora $version $darwin_arm64_hash --system=aarch64-darwin --ignore-same-version
