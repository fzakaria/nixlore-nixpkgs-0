From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neoditronix: init at 1.0.2
Date: Fri, 12 Dec 2025 06:50:33 +0000
Message-ID: <470077.patch.727c67d66fc5@nixpkgs.nixlore.dev>
In-Reply-To: <470077@nixpkgs.nixlore.dev>
References: <470077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470077/commits/727c67d66fc5856bb3fa653c70c55f93d4d44e1e
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/neoditronix/package.nix | 82 +++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/ne/neoditronix/package.nix

diff --git a/pkgs/by-name/ne/neoditronix/package.nix b/pkgs/by-name/ne/neoditronix/package.nix
new file mode 100644
index 000000000000..9b55383f2e53
--- /dev/null
+++ b/pkgs/by-name/ne/neoditronix/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  stdenvNoCC,
+  electron,
+  fetchItchIo,
+  fetchurl,
+  makeWrapper,
+  unzip,
+  copyDesktopItems,
+  makeDesktopItem,
+  imagemagick,
+  desktopToDarwinBundle,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "neoditronix";
+  version = "1.0.2";
+
+  src = fetchItchIo {
+    name = "neoditronix-win.zip";
+    gameUrl = "https://ohm002log.itch.io/neoditronix";
+    upload = "11386832";
+    hash = "sha256-Q6XXls2wYTJVgGqBEuhbzfpCSp4NA9S8poJpUe1pGhA=";
+  };
+
+  iconSrc = fetchurl {
+    url = "https://shared.fastly.steamstatic.com/community_assets/images/apps/3782120/27bb86693fce16d725a7a51118ed961ddc9eb003.ico";
+    hash = "sha256-RE+8yv3gCyjRPIj5vJSME/M89rIqm1xuiixQI4/Di0U=";
+  };
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+    unzip
+    imagemagick
+    copyDesktopItems
+  ]
+  ++ lib.optional stdenvNoCC.hostPlatform.isDarwin desktopToDarwinBundle;
+
+  strictDeps = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/opt/neoditronix
+    unzip $src resources/app.asar -d $out/opt/neoditronix
+    makeWrapper ${lib.getExe electron} $out/bin/neoditronix \
+      --add-flags "$out/opt/neoditronix/resources/app.asar" \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --inherit-argv0 \
+      --run "h=\"\''${XDG_DATA_DIR:-\$HOME/.local/share}/neoditronix\"; mkdir -p \"\$h\"; cd \"\$h\""
+
+    magick identify -format "%s %wx%h\n" "$iconSrc" | while read i size; do
+      dir="$out/share/icons/hicolor/$size/apps"
+      mkdir -p "$dir"
+      magick "$iconSrc[$i]" "$dir/neoditronix.png"
+    done
+
+    runHook postInstall
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "neoditronix";
+      desktopName = "NEODITRONIX";
+      exec = "neoditronix";
+      icon = "neoditronix";
+      comment = "Dreamcore rhythm game";
+      categories = [ "Game" ];
+    })
+  ];
+
+  meta = {
+    description = "Dreamcore rhythm game";
+    homepage = "https://ohm002log.itch.io/neoditronix";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+    platforms = lib.platforms.all;
+    mainProgram = "neoditronix";
+  };
+}
