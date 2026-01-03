From: "jim-ww" <jim.w2610@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] retoswap: init at 1.2.2
Date: Sat, 03 Jan 2026 18:54:06 +0000
Message-ID: <476674.patch.d2e0c572bed9@nixpkgs.nixlore.dev>
In-Reply-To: <476674@nixpkgs.nixlore.dev>
References: <476674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476674/commits/d2e0c572bed9dd1b350d12f000f76d6a07028ef6
X-GitHub-Login: jim-ww
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/retoswap/package.nix | 59 ++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/re/retoswap/package.nix

diff --git a/pkgs/by-name/re/retoswap/package.nix b/pkgs/by-name/re/retoswap/package.nix
new file mode 100644
index 000000000000..18b50629e147
--- /dev/null
+++ b/pkgs/by-name/re/retoswap/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  appimageTools,
+  fetchurl,
+}:
+let
+  version = "1.2.2";
+  releaseTag = "1.2.2-reto-app";
+
+  mkSrc = system: hash: {
+    url = "https://github.com/retoaccess1/haveno-reto/releases/download/${releaseTag}/haveno-v${version}-linux-${system}.AppImage";
+    hash = hash;
+  };
+
+  srcs = {
+    x86_64-linux = mkSrc "x86_64" "sha256-M+I7LRH5aBj4YxnUYOFEcRV2MeugF6A3uhGAJzqVj4o=";
+    aarch64-linux = mkSrc "aarch64" "sha256-at/ZMw1KeSLu8TBjaxoU5R9M6CnUGTuOZLHulHP6S3o=";
+  };
+
+  src = fetchurl srcs.${stdenv.hostPlatform.system};
+
+  icon = fetchurl {
+    url = "https://retoswap.com/images/webclip.png";
+    hash = "sha256-Lp0nNKL/0EwjUxa7+YeezOCMQ5AFUaISibMOs5FxziY=";
+  };
+in
+appimageTools.wrapType2 {
+  pname = "haveno-reto";
+  inherit version src;
+
+  extraInstallCommands = ''
+    mkdir -p $out/share/applications
+    mkdir -p $out/share/icons/hicolor/256x256/apps
+
+    cp ${icon} $out/share/icons/hicolor/256x256/apps/haveno-reto.png
+
+    cat > $out/share/applications/haveno-reto.desktop <<EOF
+    [Desktop Entry]
+    Type=Application
+    Name=RetoSwap
+    Exec=haveno-reto
+    Icon=haveno-reto
+    Categories=Finance;Network;
+    EOF
+  '';
+
+  meta = {
+    description = "P2P Monero decentralized exchange (DEX)";
+    homepage = "https://retoswap.com";
+    license = lib.licenses.agpl3Only;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    maintainers = [ ];
+  };
+}
