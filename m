From: "Fl-ris" <florismenninga@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tixati: init at 3.42
Date: Fri, 23 Jan 2026 10:38:48 +0000
Message-ID: <483026.patch.b40906ccaa6b@nixpkgs.nixlore.dev>
In-Reply-To: <483026@nixpkgs.nixlore.dev>
References: <483026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483026/commits/b40906ccaa6b4d70446c4221b653895980bc66e8
X-GitHub-Login: Fl-ris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Fl-ris <florismenninga@gmail.com>
---
 pkgs/by-name/ti/tixati/package.nix | 61 ++++++++++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/ti/tixati/package.nix

diff --git a/pkgs/by-name/ti/tixati/package.nix b/pkgs/by-name/ti/tixati/package.nix
new file mode 100644
index 000000000000..eb00ff451265
--- /dev/null
+++ b/pkgs/by-name/ti/tixati/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  zlib,
+  dbus,
+  glib,
+  gtk3,
+  pango,
+  gdk-pixbuf,
+  dbus-glib,
+  cairo,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tixati";
+  version = "3.42";
+
+  src = fetchurl {
+    url = "https://download.tixati.com/tixati-${finalAttrs.version}-1.x86_64.manualinstall.tar.gz";
+    hash = "sha256-tuejoQQ3W9PyvABPieiYle3QYy2JKNqDvRlorSxPuHc=";
+  };
+
+  nativeBuildInputs = [ autoPatchelfHook ];
+
+  buildInputs = [
+    zlib
+    dbus
+    glib
+    gtk3
+    pango
+    gdk-pixbuf
+    dbus-glib
+    cairo
+  ];
+
+  sourceRoot = "tixati-${finalAttrs.version}-1.x86_64.manualinstall";
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm755 tixati $out/bin/tixati
+    install -Dm644 tixati.png $out/share/pixmaps/tixati.png
+    install -Dm644 tixati.desktop $out/share/applications/tixati.desktop
+
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Simple and Easy to Use Bittorrent Client";
+    homepage = "https://www.tixati.com/";
+    downloadPage = "https://tixati.com/linux";
+    changelog = "https://tixati.com/news";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    platforms = [ "x86_64-linux" ];
+    maintainers = with lib.maintainers; [ FlorisMenninga ];
+    mainProgram = "tixati";
+  };
+})
