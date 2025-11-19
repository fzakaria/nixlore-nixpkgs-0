From: "uku" <hi@uku.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] tyrolienne: init at 1.1.0
Date: Wed, 19 Nov 2025 16:56:15 +0000
Message-ID: <463237.patch.bca518abb924@nixpkgs.nixlore.dev>
In-Reply-To: <463237@nixpkgs.nixlore.dev>
References: <463237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463237/commits/bca518abb9240cb8b30e227b71b8d271ea4e3532
X-GitHub-Login: YongDo-Hyun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/tyrolienne/package.nix | 82 ++++++++++++++++++++++++++
 1 file changed, 82 insertions(+)
 create mode 100644 pkgs/by-name/ty/tyrolienne/package.nix

diff --git a/pkgs/by-name/ty/tyrolienne/package.nix b/pkgs/by-name/ty/tyrolienne/package.nix
new file mode 100644
index 000000000000..a14327c03100
--- /dev/null
+++ b/pkgs/by-name/ty/tyrolienne/package.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  rustPlatform,
+  copyDesktopItems,
+  fetchFromGitea,
+  ffmpeg,
+  imagemagick,
+  libadwaita,
+  makeDesktopItem,
+  nix-update-script,
+  pkg-config,
+  wrapGAppsHook4,
+  zenity,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "tyrolienne";
+  version = "1.1.0";
+
+  src = fetchFromGitea {
+    domain = "git.uku3lig.net";
+    owner = "uku";
+    repo = "tyrolienne";
+    tag = finalAttrs.version;
+    hash = "sha256-LJZxQLATVGEhb0HK8PO3Fe+N+GjJdwX1Z7mOCIwQkqo=";
+  };
+
+  cargoHash = "sha256-ax8Akv26XFFxKVstUIAHUDKypzkJOS8mpBDIT3NfBbE=";
+
+  nativeBuildInputs = [
+    copyDesktopItems
+    imagemagick
+    pkg-config
+    wrapGAppsHook4
+  ];
+
+  buildInputs = [ libadwaita ];
+
+  # Tests are disabled because there are none, avoids having to recompile everything twice
+  doCheck = false;
+
+  postInstall = ''
+    for size in 16 32 48 128 256; do
+      dir="$out/share/icons/hicolor/''${size}x''${size}/apps"
+      mkdir -p "$dir"
+      magick data/icons/tyrolienne.png -resize ''${size}x "$dir/net.uku3lig.tyrolienne.png"
+    done
+  '';
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      --prefix PATH : ${
+        lib.makeBinPath [
+          ffmpeg
+          zenity
+        ]
+      }
+    )
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "net.uku3lig.tyrolienne";
+      desktopName = "Tyrolienne";
+      type = "Application";
+      comment = "Compresses and uploads videos to Zipline";
+      exec = "tyrolienne";
+      icon = "net.uku3lig.tyrolienne";
+      terminal = false;
+    })
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Simple tool to convert, upload, and embed videos to Zipline";
+    homepage = "https://git.uku3lig.net/uku/tyrolienne";
+    license = lib.licenses.mpl20;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ uku3lig ];
+    mainProgram = "tyrolienne";
+  };
+})
