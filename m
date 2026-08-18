From: "Juwan" <juwan.hwang@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zephyr: init at 2.4.3
Date: Tue, 18 Aug 2026 19:48:51 +0000
Message-ID: <554038.patch.17e8e6548f69@nixpkgs.nixlore.dev>
In-Reply-To: <554038@nixpkgs.nixlore.dev>
References: <554038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554038/commits/17e8e6548f69a7b6aa692736fccc4b79034654e2
X-GitHub-Login: Juwan-Hwang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zephyr/package.nix | 35 ++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)
 create mode 100644 pkgs/by-name/ze/zephyr/package.nix

diff --git a/pkgs/by-name/ze/zephyr/package.nix b/pkgs/by-name/ze/zephyr/package.nix
new file mode 100644
index 000000000000..02c8d5cce378
--- /dev/null
+++ b/pkgs/by-name/ze/zephyr/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+appimageTools.wrapType2 rec {
+  pname = "zephyr";
+  version = "2.4.3";
+
+  src = fetchurl {
+    url = "https://github.com/Juwan-Hwang/Zephyr/releases/download/v${version}/Zephyr_${version}_amd64-full.AppImage";
+    hash = "sha256-b0x/47aPkdcJJZ2+lxVKw2L0WU1RkFRcPzeY13QHJJ0=";
+  };
+
+  extraInstallCommands =
+    let
+      appimageContents = appimageTools.extract { inherit pname version src; };
+    in
+    ''
+      install -Dm444 ${appimageContents}/Zephyr.desktop -t $out/share/applications
+      substituteInPlace $out/share/applications/Zephyr.desktop \
+        --replace-fail 'Exec=Zephyr' 'Exec=zephyr'
+      cp -r ${appimageContents}/usr/share/icons $out/share
+    '';
+
+  meta = {
+    description = "Modern, lightweight Mihomo GUI client built with Rust and Tauri v2";
+    homepage = "https://github.com/Juwan-Hwang/Zephyr";
+    license = lib.licenses.mit;
+    mainProgram = "zephyr";
+    maintainers = [ ];
+    platforms = [ "x86_64-linux" ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
