From: "semka612" <smgmail987@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] neuro-karaoke-wrapper: init at 1.8.1
Date: Sat, 19 Sep 2026 16:14:26 +0000
Message-ID: <564974.patch.f8e3717f7b18@nixpkgs.nixlore.dev>
In-Reply-To: <564974@nixpkgs.nixlore.dev>
References: <564974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564974/commits/f8e3717f7b18693bae8c06db984f2e52b1ee4f9c
X-GitHub-Login: semka612
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ne/neuro-karaoke-wrapper/package.nix      | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)
 create mode 100644 pkgs/by-name/ne/neuro-karaoke-wrapper/package.nix

diff --git a/pkgs/by-name/ne/neuro-karaoke-wrapper/package.nix b/pkgs/by-name/ne/neuro-karaoke-wrapper/package.nix
new file mode 100644
index 000000000000..213db36fed69
--- /dev/null
+++ b/pkgs/by-name/ne/neuro-karaoke-wrapper/package.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  appimageTools,
+  fetchurl,
+}:
+
+let
+  pname = "neuro-karaoke-wrapper";
+  version = "1.8.1";
+  src = fetchurl {
+    url = "https://github.com/AferilVT/neuro-karaoke-wrapper/releases/download/v${version}/Neuro.Karaoke.Player-x86_64.AppImage";
+    hash = "sha256-2iZdZq2XkK2jlVsg1i23+9IHyV5QPNl1bxL33qk/s+E=";
+  };
+  appimageContents = appimageTools.extract {
+    inherit pname version src;
+  };
+in
+appimageTools.wrapType2 rec {
+  inherit pname version src;
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  extraInstallCommands = ''
+    install -m 444 -D \
+      ${appimageContents}/neuro-karaoke-player.desktop \
+      $out/share/applications/${pname}.desktop
+
+    substituteInPlace $out/share/applications/${pname}.desktop \
+      --replace-fail 'Exec=AppRun --no-sandbox %U' 'Exec=${pname} %U' \
+      --replace-fail 'Icon=neuro-karaoke-player' 'Icon=${pname}'
+
+    install -m 444 -D \
+      ${appimageContents}/neuro-karaoke-player.png \
+      $out/share/pixmaps/${pname}.png
+  '';
+
+  meta = {
+    description = "Neuro Karaoke Player";
+    homepage = "https://github.com/AferilVT/neuro-karaoke-wrapper";
+    changelog = "https://github.com/AferilVT/neuro-karaoke-wrapper/releases/tag/v${version}";
+    license = lib.licenses.gpl3;
+    sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
+    maintainers = [ lib.maintainers.semka612 ];
+    platforms = [ "x86_64-linux" ];
+    mainProgram = pname;
+  };
+}
