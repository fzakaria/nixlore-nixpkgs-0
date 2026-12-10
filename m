From: "Andrew Field" <27866671+andrew-field@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slippi-launcher: init at 2.15.2
Date: Thu, 10 Dec 2026 13:06:14 +0000
Message-ID: <600345.patch.c51235546d64@nixpkgs.nixlore.dev>
In-Reply-To: <600345@nixpkgs.nixlore.dev>
References: <600345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600345/commits/c51235546d64b1f63b573b81657b5b5e25bd360d
X-GitHub-Login: andrew-field
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slippi-launcher/package.nix | 41 +++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/sl/slippi-launcher/package.nix

diff --git a/pkgs/by-name/sl/slippi-launcher/package.nix b/pkgs/by-name/sl/slippi-launcher/package.nix
new file mode 100644
index 000000000000..a3b14d39b39c
--- /dev/null
+++ b/pkgs/by-name/sl/slippi-launcher/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+
+appimageTools.wrapType2 (finalAttrs: {
+  pname = "slippi-launcher";
+  version = "2.15.2";
+
+  src = fetchurl {
+    url = "https://github.com/project-slippi/slippi-launcher/releases/download/v${finalAttrs.version}/Slippi-Launcher-${finalAttrs.version}-x86_64.AppImage";
+    hash = "sha256-Gq4JuCrKfdUd0Qmc6QslIDncEFCfFwjt1VAekXiZHJY=";
+  };
+
+  extraPkgs = pkgs: [ pkgs.curl ];
+
+  extraInstallCommands = ''
+    # Desktop entry.
+    install -m 444 -D ${finalAttrs.contents}/slippi-launcher.desktop $out/share/applications/slippi-launcher.desktop
+
+    # Icon.
+    install -m 444 -D ${finalAttrs.contents}/slippi-launcher.png $out/share/pixmaps/slippi-launcher.png
+
+    # Point to the right file.
+    substituteInPlace $out/share/applications/slippi-launcher.desktop \
+      --replace-fail 'Exec=AppRun' 'Exec=slippi-launcher'
+  '';
+
+  meta = {
+    description = "The way to play Slippi Online and watch replays";
+    longDescription = "The Slippi Launcher acts as a one stop shop for everything Slippi related. It handles updating Slippi Dolphin, playing Slippi Online, launching and analyzing replays, and more";
+    homepage = "https://slippi.gg";
+    downloadPage = "https://github.com/project-slippi/slippi-launcher";
+    changelog = "https://github.com/project-slippi/slippi-launcher/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ andrewfield ];
+    mainProgram = "slippi-launcher";
+    platforms = [ "x86_64-linux" ];
+  };
+})
