From: "Liam" <119797945+liamthexpl0rer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trucky: init at 3.8.2
Date: Sun, 22 Mar 2026 15:52:49 +0000
Message-ID: <502236.patch.ae708590e2ae@nixpkgs.nixlore.dev>
In-Reply-To: <502236@nixpkgs.nixlore.dev>
References: <502236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502236/commits/ae708590e2ae5bcab88c1fb42b13586778ddad9c
X-GitHub-Login: liamthexpl0rer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trucky/package.nix | 39 ++++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)
 create mode 100644 pkgs/by-name/tr/trucky/package.nix

diff --git a/pkgs/by-name/tr/trucky/package.nix b/pkgs/by-name/tr/trucky/package.nix
new file mode 100644
index 000000000000..66b0143ed9a2
--- /dev/null
+++ b/pkgs/by-name/tr/trucky/package.nix
@@ -0,0 +1,39 @@
+{
+  fetchurl,
+  appimageTools,
+  lib,
+}:
+
+let
+  pname = "trucky";
+  version = "3.8.2";
+
+  src = fetchurl {
+    url = "https://web.archive.org/web/20260328182310/https://client-download.truckyapp.com/linux/latest/Trucky.AppImage";
+    hash = "sha256-8F6tIyooqzjgH2+qHsaoFwJkFzzW07fjqK9znDW/AyA=3";
+  };
+
+  appimageContents = appimageTools.extract { inherit pname version src; };
+in
+appimageTools.wrapType2 rec {
+  inherit pname version src;
+
+  extraBwrapArgs = [ "--setenv QT_QPA_PLATFORM xcb" ];
+
+  extraInstallCommands = ''
+    install -Dm444 ${appimageContents}/trucky-electron.desktop $out/share/applications/trucky-electron.desktop
+    substituteInPlace $out/share/applications/trucky-electron.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=${pname}'
+
+    install -Dm444 ${appimageContents}/trucky-electron.png $out/share/icons/hicolor/48x48/apps/trucky-electron.png
+  '';
+
+  meta = {
+    description = "The Virtual Trucker Companion";
+    homepage = "https://truckyapp.com/";
+    downloadPage = "https://truckyapp.com/client-download-linux";
+    license = lib.licenses.unfree;
+    maintainers = [ lib.maintainers.liamthexpl0rer ];
+    platforms = lib.platforms.all;
+  };
+}
