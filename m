From: "Perchun Pak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arctracker-link: init at 2.1.8
Date: Thu, 29 Oct 2026 21:50:26 +0000
Message-ID: <580698.patch.2049d5210daa@nixpkgs.nixlore.dev>
In-Reply-To: <580698@nixpkgs.nixlore.dev>
References: <580698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580698/commits/2049d5210daa539880d9e3bcc74c278a91397153
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arctracker-link/package.nix | 57 +++++++++++++++++++++
 1 file changed, 57 insertions(+)
 create mode 100644 pkgs/by-name/ar/arctracker-link/package.nix

diff --git a/pkgs/by-name/ar/arctracker-link/package.nix b/pkgs/by-name/ar/arctracker-link/package.nix
new file mode 100644
index 000000000000..723b01a8d73c
--- /dev/null
+++ b/pkgs/by-name/ar/arctracker-link/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+  makeWrapper,
+}:
+appimageTools.wrapType2 (finalAttrs: {
+  pname = "arctracker-link";
+  version = "2.1.8";
+
+  src = fetchurl {
+    url = "https://cdn.arctracker.io/link/linux/ARC-Tracker-Link-${finalAttrs.version}-x86_64.AppImage";
+    hash = "sha256-ERdbVsmIUwK6wA0LQDba0ZKYk6bvr4vXYJLEqYvokUg=";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  extraInstallCommands =
+    let
+      appimageContents = appimageTools.extract {
+        inherit (finalAttrs) version pname src;
+      };
+    in
+    # bash
+    ''
+      install -m 444 -D \
+        ${appimageContents}/usr/share/applications/arctracker-link.desktop \
+        "$out/share/applications/arctracker-link.desktop"
+      install -m 444 -D \
+        ${appimageContents}/usr/share/icons/hicolor/256x256/apps/arctracker-link.png \
+        "$out/share/icons/hicolor/256x256/apps/arctracker-link.png"
+
+      substituteInPlace "$out/share/applications/arctracker-link.desktop" \
+        --replace-fail \
+          'Exec=arctracker-link' \
+          "Exec=$out/bin/arctracker-link"
+
+      wrapProgram "$out/bin/arctracker-link" \
+        --set APPIMAGE "$out/bin/arctracker-link"
+    '';
+
+  extraPkgs = pkgs: [
+    pkgs.libayatana-appindicator
+    pkgs.libsoup_3
+    pkgs.webkitgtk_4_1
+  ];
+
+  meta = {
+    description = "Link your ARC Raiders account with arctracker.io";
+    homepage = "https://arctracker.io";
+    license = lib.licenses.unfree;
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ lib.maintainers.PerchunPak ];
+    mainProgram = "arctracker-link";
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+  };
+})
