From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beatoraja-bin: init at 0.8.8
Date: Thu, 26 Mar 2026 07:14:07 +0000
Message-ID: <503628.patch.eed382982805@nixpkgs.nixlore.dev>
In-Reply-To: <503628@nixpkgs.nixlore.dev>
References: <503628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503628/commits/eed382982805b4dac3a18348c68cc795651f4d62
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/beatoraja-bin/launcher.sh |  31 +++++
 pkgs/by-name/be/beatoraja-bin/package.nix | 154 ++++++++++++++++++++++
 2 files changed, 185 insertions(+)
 create mode 100644 pkgs/by-name/be/beatoraja-bin/launcher.sh
 create mode 100644 pkgs/by-name/be/beatoraja-bin/package.nix

diff --git a/pkgs/by-name/be/beatoraja-bin/launcher.sh b/pkgs/by-name/be/beatoraja-bin/launcher.sh
new file mode 100644
index 000000000000..af229ecbf629
--- /dev/null
+++ b/pkgs/by-name/be/beatoraja-bin/launcher.sh
@@ -0,0 +1,31 @@
+runtime_home="${XDG_DATA_HOME:-$HOME/.local/share}/beatoraja"
+
+mkdir -p "$runtime_home"
+
+for src in folder random table; do
+  if [[ ! -d "$runtime_home/$src" ]]; then
+    cp -r $out/share/beatoraja/$src "$runtime_home"
+    chmod -R u+w "$runtime_home/$src"
+  fi
+done
+
+lnSrc() {
+  if [[ -e "$runtime_home/$1" ]] then
+    if [[ -L "$runtime_home/$1" ]]; then
+      rm "$runtime_home/$1"
+    else
+      mv "$runtime_home/$1" "$runtime_home/$1.bak"
+    fi
+  fi
+  mkdir -p "$runtime_home/$(dirname $1)"
+  ln -s $out/share/beatoraja/$1 "$runtime_home/$1"
+}
+
+lnSrc defaultsound
+lnSrc font
+lnSrc ir
+for src in $out/share/beatoraja/{skin,sound,bgm}/*; do
+  lnSrc "$(basename $(dirname $src))/$(basename $src)"
+done
+
+cd "$runtime_home"
diff --git a/pkgs/by-name/be/beatoraja-bin/package.nix b/pkgs/by-name/be/beatoraja-bin/package.nix
new file mode 100644
index 000000000000..06f243f87f2e
--- /dev/null
+++ b/pkgs/by-name/be/beatoraja-bin/package.nix
@@ -0,0 +1,154 @@
+{
+  lib,
+  stdenv,
+  stdenvNoCC,
+  fetchFromGitHub,
+  fetchzip,
+  jre,
+  makeWrapper,
+  imagemagick,
+  openal,
+  portaudio,
+  copyDesktopItems,
+  makeDesktopItem,
+  cmake,
+  writeScript,
+  desktopToDarwinBundle,
+}:
+
+let
+  jre' = jre.override { enableJavaFX = true; };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "beatoraja-bin";
+  version = "0.8.8";
+
+  src = fetchzip {
+    url = "https://mocha-repository.info/download/beatoraja${finalAttrs.version}-modernchic.zip";
+    hash = "sha256-TujfJ7hgjEKs5NbGvwo3/nkbJFvcZ4mefgkdp6oQHw4=";
+  };
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+    imagemagick
+  ]
+  ++ lib.optional stdenvNoCC.hostPlatform.isDarwin desktopToDarwinBundle;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/share/beatoraja
+    cp -r * $out/share/beatoraja
+
+    rm $out/share/beatoraja/*.{bat,dll,command}
+    rm -r $out/share/beatoraja/manual
+
+    makeWrapper ${lib.getExe jre'} $out/bin/beatoraja \
+      --add-flags -Xms1g \
+      --add-flags -Xmx4g \
+      --add-flags -Dsun.java2d.opengl=true \
+      --add-flags -Dawt.useSystemAAFontSettings=on \
+      --add-flags -Dswing.aatext=true \
+      --add-flags -Dswing.defaultlaf=com.sun.java.swing.plaf.gtk.GTKLookAndFeel \
+      --add-flags -jar \
+      --add-flags $out/share/beatoraja/beatoraja.jar \
+      --prefix ${if stdenvNoCC.hostPlatform.isDarwin then "DY" else ""}LD_LIBRARY_PATH : ${
+        lib.makeLibraryPath [
+          openal
+          finalAttrs.passthru.jportaudio
+        ]
+      } \
+      --run "out=$out; $(cat ${./launcher.sh})"
+
+    # the upstream does not have a canonical icon, but this picture is iconic for modernchic, so it should be appropriate
+    for size in 16 32 48 64 128 144; do
+      mkdir -p $out/share/icons/hicolor/''${size}x$size/apps
+      magick skin/ModernChic/Result/parts/char/isclear/clear/yuki.png \
+        -crop 144x144+895+350 \
+        -resize ''${size}x$size \
+        $out/share/icons/hicolor/''${size}x$size/apps/beatoraja.png
+    done
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "beatoraja";
+      comment = finalAttrs.meta.description;
+      desktopName = "beatoraja";
+      exec = "beatoraja %U";
+      icon = "beatoraja";
+      startupWMClass = "bms.player.beatoraja.MainLoader";
+      categories = [ "Game" ];
+    })
+  ];
+
+  passthru.updateScript = writeScript "update.sh" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl jq common-updater-scripts
+
+    set -euo pipefail
+
+    update-source-version beatoraja-bin $(grep -Eo '[0-9]+\.[0-9]+\.[0-9]' <(curl -s 'https://mocha-repository.info/download.php') | head -n 1)
+
+    response=$(curl ''${GITHUB_TOKEN:+-u ":$GITHUB_TOKEN"} -sL "https://api.github.com/repos/philburk/portaudio-java/commits?per_page=1")
+    rev=$(echo "$response" | jq -r '.[0].sha')
+    date=$(echo "$response" | jq -r '.[0].commit.committer.date' | cut -c1-10)
+    update-source-version beatoraja-bin.passthru.jportaudio 0-unstable-$date --rev=$rev
+  '';
+
+  passthru.jportaudio = stdenv.mkDerivation (finalAttrs: {
+    pname = "jportaudio";
+    version = "0-unstable-2026-02-13";
+
+    src = fetchFromGitHub {
+      owner = "philburk";
+      repo = "portaudio-java";
+      rev = "d185a5322ecbe8bd209e14e7341fb73d0c7d2cc3";
+      hash = "sha256-XG1bJm0hDSF4cE2OvQ5bvN8pmaKwIl9zDlsRCnTXnLc=";
+    };
+
+    nativeBuildInputs = [ cmake ];
+
+    buildInputs = [
+      jre'
+      portaudio
+    ];
+
+    postInstall = ''
+      # the jportaudio library bundled in beatoraja looks for libjportaudio.so instead
+      ln -s $out/lib/libjportaudio_0_1_0.so $out/lib/libjportaudio.so
+    '';
+
+    meta = {
+      description = "Java wrapper for the PortAudio audio library";
+      homepage = "https://github.com/philburk/portaudio-java";
+      license = lib.licenses.mit;
+      platforms = lib.platforms.unix;
+      maintainers = with lib.maintainers; [ ulysseszhan ];
+    };
+  });
+
+  meta = {
+    description = "Cross-platform rhythm game based on Java and libGDX";
+    homepage = "https://mocha-repository.info";
+    downloadPage = "https://mocha-repository.info/download.php";
+    license = with lib.licenses; [
+      gpl3Only
+      unfree # ModernChic
+    ];
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+      "x86_64-darwin"
+    ];
+    sourceProvenance = with lib.sourceTypes; [
+      binaryBytecode
+      binaryNativeCode
+    ];
+    mainProgram = "beatoraja";
+  };
+})
