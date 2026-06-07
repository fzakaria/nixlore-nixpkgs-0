From: "Henri Peurasaari" <henri.peurasaari@helsinki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] archon-lite: init at 9.3.66
Date: Sun, 07 Jun 2026 22:44:59 +0000
Message-ID: <529294.patch.478bc73437d1@nixpkgs.nixlore.dev>
In-Reply-To: <529294@nixpkgs.nixlore.dev>
References: <529294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529294/commits/478bc73437d1afc81037597478a82384d63fdfb2
X-GitHub-Login: hekazu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/archon-lite/package.nix | 32 +++++++++++++++++++++++++
 1 file changed, 32 insertions(+)
 create mode 100644 pkgs/by-name/ar/archon-lite/package.nix

diff --git a/pkgs/by-name/ar/archon-lite/package.nix b/pkgs/by-name/ar/archon-lite/package.nix
new file mode 100644
index 000000000000..66fbcee2e7d8
--- /dev/null
+++ b/pkgs/by-name/ar/archon-lite/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+
+let
+  pname = "archon-lite";
+  version = "9.3.66";
+  src = fetchurl {
+    url = "https://github.com/RPGLogs/Uploaders-archon-lite/releases/download/v${version}/archon-lite-v${version}.AppImage";
+    hash = "sha256-ZIonMhnX574Ykv3/7jX7MUfHi05sdsos0AhE8Cyw0Ao=";
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  strictDeps = true;
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Application for uploading MMORPG combat logs";
+    homepage = "https://www.archon.gg/download";
+    downloadPage = "https://github.com/RPGLogs/Uploaders-archon-lite/releases/latest";
+    license = lib.licenses.unfree; # no license listed
+    mainProgram = "archon-lite";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ hekazu ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
