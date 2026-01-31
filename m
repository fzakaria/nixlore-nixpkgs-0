From: "yunfachi" <yunfachi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] cubelify: init at 1.25.9
Date: Sat, 31 Jan 2026 00:38:11 +0000
Message-ID: <485516.patch.b9d7e27b7c16@nixpkgs.nixlore.dev>
In-Reply-To: <485516@nixpkgs.nixlore.dev>
References: <485516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485516/commits/b9d7e27b7c164ecc2e2452ddb418ce6934a8ddc2
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cubelify/package.nix | 41 ++++++++++++++++++++++++++++
 pkgs/by-name/cu/cubelify/update.sh   | 12 ++++++++
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/by-name/cu/cubelify/package.nix
 create mode 100755 pkgs/by-name/cu/cubelify/update.sh

diff --git a/pkgs/by-name/cu/cubelify/package.nix b/pkgs/by-name/cu/cubelify/package.nix
new file mode 100644
index 000000000000..168245ba8d9d
--- /dev/null
+++ b/pkgs/by-name/cu/cubelify/package.nix
@@ -0,0 +1,41 @@
+{
+  appimageTools,
+  fetchurl,
+  lib,
+  makeWrapper,
+}:
+appimageTools.wrapType2 rec {
+  pname = "cubelify";
+  version = "1.25.9";
+
+  src = fetchurl {
+    url = "https://storage.cubelify.com/overlay/v1/Cubelify%20Overlay-${version}.AppImage";
+    hash = "sha512-2Kkd8nH//UBYL7K01bZWlOUBTfHpp8GjtB0LwYxp/+/yJJfGq+3eTQGJnlt0mHcnIauVy1ep4IKlPSJQqtigKA==";
+  };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  extraInstallCommands =
+    let
+      contents = appimageTools.extract { inherit pname version src; };
+    in
+    ''
+      wrapProgram $out/bin/cubelify \
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+      install -Dm444 ${contents}/cubelify-overlay.desktop -t $out/share/applications/
+      install -Dm444 ${contents}/cubelify-overlay.png -t $out/share/pixmaps/
+      substituteInPlace $out/share/applications/cubelify-overlay.desktop \
+        --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=cubelify' \
+    '';
+
+  passthru.updateScript = ./update.sh;
+
+  meta = {
+    description = "Powerful and feature-rich Hypixel anti-sniping stats overlay";
+    homepage = "https://cubelify.com/";
+    license = with lib.licenses; [ unfree ];
+    mainProgram = "cubelify";
+    maintainers = with lib.maintainers; [ yunfachi ];
+    platforms = [ "x86_64-linux" ];
+  };
+}
diff --git a/pkgs/by-name/cu/cubelify/update.sh b/pkgs/by-name/cu/cubelify/update.sh
new file mode 100755
index 000000000000..c9f5b0e2396f
--- /dev/null
+++ b/pkgs/by-name/cu/cubelify/update.sh
@@ -0,0 +1,12 @@
+#!/usr/bin/env nix-shell
+#!nix-shell -i bash -p curl yq
+set -eu -o pipefail
+
+target="$(dirname "$(readlink -f "$0")")/package.nix"
+host="https://storage.cubelify.com"
+metadata=$(curl "$host/overlay/v1/latest-linux.yml")
+version=$(echo "$metadata" | yq .version -r | cut -d- -f1)
+hash=$(echo "$metadata" | yq .sha512 -r)
+
+sed -i "s@version = .*;@version = \"$version\";@g" "$target"
+sed -i "s@hash.* = .*;@hash = \"sha512-$hash\";@g" "$target"
