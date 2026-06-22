From: "Henri Peurasaari" <henri.peurasaari@helsinki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] archon-lite: init at 9.3.85
Date: Mon, 22 Jun 2026 19:40:28 +0000
Message-ID: <534358.patch.ef475440c846@nixpkgs.nixlore.dev>
In-Reply-To: <534358@nixpkgs.nixlore.dev>
References: <534358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534358/commits/ef475440c846d88cb72a7b2e458871aed03b9723
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: sophiebsw <sophiebsw@gmail.com>
Co-authored-by: hekazu <henri.peurasaari@helsinki.fi>
(cherry picked from commit ea358ade83694da9492e8e83a7a0d93865df9d61)
---
 pkgs/by-name/ar/archon-lite/package.nix | 33 +++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/ar/archon-lite/package.nix

diff --git a/pkgs/by-name/ar/archon-lite/package.nix b/pkgs/by-name/ar/archon-lite/package.nix
new file mode 100644
index 000000000000..3e340f2d8e22
--- /dev/null
+++ b/pkgs/by-name/ar/archon-lite/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+  nix-update-script,
+}:
+let
+  pname = "archon-lite";
+  version = "9.3.85";
+  src = fetchurl {
+    url = "https://github.com/RPGLogs/Uploaders-archon-lite/releases/download/v${version}/archon-lite-v${version}.AppImage";
+    hash = "sha256-ooNvgbtV6HKgzRLgHZul92NLnEB8oX6fHL6iwfHajVA=";
+  };
+in
+appimageTools.wrapType2 {
+  inherit pname version src;
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Application for uploading MMORPG combat logs";
+    homepage = "https://www.archon.gg/download";
+    downloadPage = "https://github.com/RPGLogs/Uploaders-archon-lite/releases/tag/v${version}";
+    license = lib.licenses.unfree; # no license listed
+    mainProgram = "archon-lite";
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [
+      hekazu
+      sophiebsw
+    ];
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+  };
+}
