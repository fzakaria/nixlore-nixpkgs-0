From: "lPhiNix" <152783810+lPhiNix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] atlauncher-bin: init at 3.4.41.2
Date: Tue, 25 Aug 2026 22:25:47 +0000
Message-ID: <556553.patch.e3c2c8f0797c@nixpkgs.nixlore.dev>
In-Reply-To: <556553@nixpkgs.nixlore.dev>
References: <556553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556553/commits/e3c2c8f0797ca15dbf9e168c93b55834c232da2f
X-GitHub-Login: lPhiNix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            |  6 ++
 pkgs/by-name/at/atlauncher-bin/package.nix | 86 ++++++++++++++++++++++
 2 files changed, 92 insertions(+)
 create mode 100644 pkgs/by-name/at/atlauncher-bin/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f4923a3f794e..8d7885264399 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16716,6 +16716,12 @@
     githubId = 4030336;
     name = "Luna Perroni";
   };
+  lPhiNix = {
+    github = "lPhiNix";
+    githubId = 152783810;
+    name = "lPhiNix";
+    email = "pmp.contact@proton.me";
+  };
   lpostula = {
     email = "lois@postu.la";
     github = "loispostula";
diff --git a/pkgs/by-name/at/atlauncher-bin/package.nix b/pkgs/by-name/at/atlauncher-bin/package.nix
new file mode 100644
index 000000000000..3b5b16ba1fe0
--- /dev/null
+++ b/pkgs/by-name/at/atlauncher-bin/package.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  fetchurl,
+  jre,
+  makeWrapper,
+  stdenvNoCC,
+  libglvnd,
+  libpulseaudio,
+  udev,
+  libxxf86vm,
+  libxcursor,
+  libx11,
+}:
+let
+  version = "3.4.41.2";
+  runtimeLibraries = [
+    libglvnd
+    libpulseaudio
+    udev
+    libx11
+    libxcursor
+    libxxf86vm
+  ];
+  assets = fetchurl {
+    url = "https://github.com/ATLauncher/ATLauncher/archive/refs/tags/v${version}.tar.gz";
+    hash = "sha256-kQHZcoJLArYoQivZ/c9UTGoXIXXUwFnVK84leyZ7KHM=";
+  };
+in
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "atlauncher-bin";
+  inherit version;
+
+  src = fetchurl {
+    url = "https://github.com/ATLauncher/ATLauncher/releases/download/v${finalAttrs.version}/ATLauncher-${finalAttrs.version}.jar";
+    hash = "sha256-XtOR4SV2qEy/g+GTac6A85dxatZxDksF+nKNqxvYlBQ=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/{bin,share/java}
+    cp $src $out/share/java/ATLauncher.jar
+
+    makeWrapper ${lib.getExe jre} $out/bin/atlauncher \
+      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath runtimeLibraries}" \
+      --add-flags "-jar $out/share/java/ATLauncher.jar" \
+      --add-flags "--working-dir \"\''${XDG_DATA_HOME:-\$HOME/.local/share}/ATLauncher\"" \
+      --add-flags "--no-launcher-update"
+
+    runHook postInstall
+  '';
+
+  postInstall = ''
+    assetsDir="$TMPDIR/atlauncher-assets"
+    mkdir -p "$assetsDir"
+    tar xzf ${assets} -C "$assetsDir" --strip-components=1
+    commonDir="$assetsDir/packaging/linux/_common"
+
+    install -D -m444 "$commonDir/atlauncher.desktop" -t $out/share/applications
+    install -D -m444 "$commonDir/atlauncher.metainfo.xml" -t $out/share/metainfo
+    install -D -m444 "$commonDir/atlauncher.png" -t $out/share/icons/hicolor/128x128/apps
+    install -D -m444 "$commonDir/atlauncher.svg" -t $out/share/icons/hicolor/scalable/apps
+  '';
+
+  meta = {
+    changelog = "https://github.com/ATLauncher/ATLauncher/blob/v${finalAttrs.version}/CHANGELOG.md";
+    description = "Simple and easy to use Minecraft launcher which contains many different modpacks (official binary distribution)";
+    downloadPage = "https://atlauncher.com/downloads";
+    homepage = "https://atlauncher.com";
+    license = lib.licenses.gpl3;
+    mainProgram = "atlauncher";
+    maintainers = with lib.maintainers; [
+      getpsyched
+      lPhiNix
+    ];
+    platforms = lib.platforms.all;
+    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
+  };
+})
