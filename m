From: "William Brockhus" <pickeringw@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] thorium-reader: init at v3.2.2
Date: Wed, 17 Sep 2025 02:43:20 +0000
Message-ID: <443639.patch.639cede29296@nixpkgs.nixlore.dev>
In-Reply-To: <443639@nixpkgs.nixlore.dev>
References: <443639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443639/commits/639cede29296912499f5cab2942ab8abf60773c9
X-GitHub-Login: YodaDaCoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/th/thorium-reader/package.nix | 78 ++++++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/by-name/th/thorium-reader/package.nix

diff --git a/pkgs/by-name/th/thorium-reader/package.nix b/pkgs/by-name/th/thorium-reader/package.nix
new file mode 100644
index 000000000000..c50d24dc2e69
--- /dev/null
+++ b/pkgs/by-name/th/thorium-reader/package.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  nodejs_24,
+  makeWrapper,
+  electron,
+  copyDesktopItems,
+  makeDesktopItem,
+}:
+
+buildNpmPackage (finalAttrs: {
+  pname = "thorium-reader";
+  version = "3.2.2";
+  nodejs = nodejs_24;
+  npmDepsHash = "sha256-T70Oxn97oDyFSxkJ55nlM2ET0UEWpo8ahnipkUwgTcM=";
+  makeCacheWritable = true;
+
+  src = fetchFromGitHub {
+    owner = "edrlab";
+    repo = "thorium-reader";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-+1cc8UxcLaqC6Yrc4RYAKDZ4hzoz0eX31HaiUtp/znE=";
+  };
+
+  env.ELECTRON_SKIP_BINARY_DOWNLOAD = "1";
+
+  nativeBuildInputs = [
+    makeWrapper
+    copyDesktopItems
+  ];
+
+  postInstall = ''
+    install -Dpm644 resources/icon.png $out/share/icons/hicolor/1024x1024/apps/thorium-reader.png
+
+    cp -r dist/* $out/lib/node_modules/EDRLab.ThoriumReader/
+
+    makeWrapper '${lib.getExe electron}' "$out/bin/thorium-reader" \
+      --add-flags $out/lib/node_modules/EDRLab.ThoriumReader \
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --set-default ELECTRON_IS_DEV 0 \
+      --inherit-argv0
+  '';
+
+  desktopItems = [
+    (makeDesktopItem {
+      name = "thorium-reader";
+      desktopName = "Thorium";
+      exec = "thorium-reader %u";
+      terminal = false;
+      type = "Application";
+      icon = "thorium-reader";
+      startupWMClass = "thorium-reader";
+      mimeTypes = [
+        "application/epub+zip"
+        "application/daisy+zip"
+        "application/vnd.readium.lcp.license.v1.0+json"
+        "application/audiobook+zip"
+        "application/webpub+zip"
+        "application/audiobook+lcp"
+        "application/pdf+lcp"
+        "x-scheme-handler/thorium"
+        "x-scheme-handler/opds"
+      ];
+      comment = "Desktop application to read ebooks";
+      categories = [ "Office" ];
+    })
+  ];
+
+  meta = {
+    description = "EPUB reader";
+    homepage = "https://www.edrlab.org/software/thorium-reader/";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ YodaDaCoda ];
+    platforms = lib.platforms.all;
+    mainProgram = "thorium-reader";
+  };
+})
