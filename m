From: "STSchiff" <6112968+chrisheib@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exiled-exchange-2: init at 0.12.8
Date: Thu, 27 Nov 2025 00:20:28 +0000
Message-ID: <465434.patch.b6f3fb084eac@nixpkgs.nixlore.dev>
In-Reply-To: <465434@nixpkgs.nixlore.dev>
References: <465434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465434/commits/b6f3fb084eacccbcdffd32867a2292c67bf7c59c
X-GitHub-Login: chrisheib
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exiled-exchange-2/package.nix | 52 +++++++++++++++++++
 1 file changed, 52 insertions(+)
 create mode 100644 pkgs/by-name/ex/exiled-exchange-2/package.nix

diff --git a/pkgs/by-name/ex/exiled-exchange-2/package.nix b/pkgs/by-name/ex/exiled-exchange-2/package.nix
new file mode 100644
index 000000000000..a0ec923ab166
--- /dev/null
+++ b/pkgs/by-name/ex/exiled-exchange-2/package.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+
+let
+  version = "0.12.8";
+  pname = "Exiled-Exchange-2";
+
+  src = fetchurl {
+    url = "https://github.com/Kvan7/Exiled-Exchange-2/releases/download/v${version}/Exiled-Exchange-2-${version}.AppImage";
+    hash = "sha256-hGUmwyhFsM+8XTrFCuaLVYAA85jwrKCftkQ/wlViRHI=";
+  };
+
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 rec {
+  inherit pname version src;
+  extraInstallCommands = ''
+    # Copy any extracted hicolor icons from the AppImage extraction output for the desktop file
+    if [ -d "${appimageContents}/usr/share/icons/hicolor" ]; then
+      find "${appimageContents}/usr/share/icons/hicolor" -type f -name "exiled-exchange-2.png" | while read -r f; do
+        rel=$(printf '%s' "$f" | sed -e "s|^${appimageContents}/usr/share/icons/hicolor/||")
+        dir=$(dirname "$rel")
+        mkdir -p "$out/share/icons/hicolor/$dir"
+        install -m 644 "$f" "$out/share/icons/hicolor/$rel"
+      done
+    fi
+
+    mkdir -p "$out/share/applications"
+
+    printf "%s\n" \
+      "[Desktop Entry]" \
+      "Type=Application" \
+      "Name=Exiled Exchange 2" \
+      "Exec=${pname}" \
+      "Icon=exiled-exchange-2" \
+      "Categories=Game;" \
+      > "$out/share/applications/${pname}.desktop"
+  '';
+
+  meta = {
+    description = "Companion app for the game Path of Exile 2 for trade price checking";
+    homepage = "https://kvan7.github.io/Exiled-Exchange-2/quick-start";
+    downloadPage = "https://github.com/Kvan7/Exiled-Exchange-2/releases";
+    license = lib.licenses.mit;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    maintainers = with lib.maintainers; [ chrisheib ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
