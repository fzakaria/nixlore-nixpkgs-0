From: "Emiliano Panaro" <dev@ronapa.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] internxt-drive: init at 2.5.3
Date: Sat, 18 Apr 2026 22:17:07 +0000
Message-ID: <511247.patch.dc08822cd208@nixpkgs.nixlore.dev>
In-Reply-To: <511247@nixpkgs.nixlore.dev>
References: <511247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511247/commits/dc08822cd20804b280ea1854dfc8ac376c9679c5
X-GitHub-Login: e1618033
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/internxt-drive/package.nix | 30 ++++++++++++++++++++++
 1 file changed, 30 insertions(+)
 create mode 100644 pkgs/by-name/in/internxt-drive/package.nix

diff --git a/pkgs/by-name/in/internxt-drive/package.nix b/pkgs/by-name/in/internxt-drive/package.nix
new file mode 100644
index 000000000000..cc36966e37bd
--- /dev/null
+++ b/pkgs/by-name/in/internxt-drive/package.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+
+(appimageTools.wrapType2 rec {
+  pname = "internxt-drive";
+  version = "2.5.3";
+
+  src = fetchurl {
+    url = "https://github.com/internxt/drive-desktop-linux/releases/download/v${version}/Internxt-${version}.AppImage";
+    hash = "sha256-aUly3nPenLEqwxLwB/7/8V9dQk/FDw84b75FQNWIEQ8=";
+  };
+
+  extraPkgs = pkgs: with pkgs; [ fuse2 ];
+
+  meta = with lib; {
+    description = "Internxt Drive desktop client for encrypted cloud storage";
+    homepage = "https://internxt.com";
+    license = licenses.agpl3Only; # aggiorna dopo il curl
+    platforms = [ "x86_64-linux" ];
+    maintainers = with maintainers; [ e1618033 ];
+    sourceProvenance = [ sourceTypes.binaryNativeCode ];
+  };
+}).overrideAttrs
+  (_: {
+    strictDeps = true;
+    __structuredAttrs = true;
+  })
