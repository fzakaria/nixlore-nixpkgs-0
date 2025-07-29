From: "AngeloFrangione" <angelo@frangione.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] deezer-desktop init at 7.0.120
Date: Tue, 29 Jul 2025 17:30:27 +0000
Message-ID: <429417.patch.e26807b374d5@nixpkgs.nixlore.dev>
In-Reply-To: <429417@nixpkgs.nixlore.dev>
References: <429417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429417/commits/e26807b374d58892fd63728cb58ad35379ac3f9b
X-GitHub-Login: Sulfiore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deezer-desktop/package.nix | 39 ++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/de/deezer-desktop/package.nix

diff --git a/pkgs/by-name/de/deezer-desktop/package.nix b/pkgs/by-name/de/deezer-desktop/package.nix
new file mode 100644
index 000000000000..4258438c03c8
--- /dev/null
+++ b/pkgs/by-name/de/deezer-desktop/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+
+appimageTools.wrapType2 rec {
+  pname = "deezer-desktop";
+  version = "7.0.120";
+  arch = "x86_64";
+
+  src = fetchurl {
+    url = "https://github.com/aunetx/deezer-linux/releases/download/v${version}/deezer-desktop-${version}-${arch}.AppImage";
+    hash = "sha256-I9ElhNTwW1qIbCb5tq9iTIsnpGs+G5cNxq5XdJ8kEt4=";
+  };
+
+  extraInstallCommands =
+    let
+      contents = appimageTools.extract { inherit pname version src; };
+    in
+    ''
+      install -m 444 -D ${contents}/deezer-desktop.desktop -t $out/share/applications
+
+      substituteInPlace $out/share/applications/deezer-desktop.desktop \
+        --replace "Exec=AppRun" "Exec=${pname}"
+
+      cp -r ${contents}/usr/share/* $out/share
+    '';
+
+  meta = {
+    description = "Universal linux port of deezer";
+    homepage = "https://github.com/aunetx/deezer-linux/";
+    downloadPage = "https://github.com/aunetx/deezer-linux/releases";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ afrangio ];
+    platforms = lib.platforms.linux;
+    mainProgram = "deezer-desktop";
+  };
+}
