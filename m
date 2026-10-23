From: "patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framesh: drop
Date: Fri, 23 Oct 2026 15:46:39 +0000
Message-ID: <577924.patch.a0ac853950a0@nixpkgs.nixlore.dev>
In-Reply-To: <577924@nixpkgs.nixlore.dev>
References: <577924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577924/commits/a0ac853950a05b04423d4a0bb2878edf2b2f3858
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/framesh/package.nix | 43 -----------------------------
 pkgs/top-level/aliases.nix          |  1 +
 2 files changed, 1 insertion(+), 43 deletions(-)
 delete mode 100644 pkgs/by-name/fr/framesh/package.nix

diff --git a/pkgs/by-name/fr/framesh/package.nix b/pkgs/by-name/fr/framesh/package.nix
deleted file mode 100644
index 11517d16a34f..000000000000
--- a/pkgs/by-name/fr/framesh/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  fetchurl,
-  appimageTools,
-  makeWrapper,
-}:
-
-let
-  pname = "framesh";
-  version = "0.6.11";
-  src = fetchurl {
-    url = "https://github.com/floating/frame/releases/download/v${version}/Frame-${version}.AppImage";
-    hash = "sha256-t60jsA4ojXF805OUrqIOdk8eP9PlwA/g0XxEBCahmb4=";
-  };
-
-  appimageContents = appimageTools.extract {
-    inherit pname version src;
-  };
-in
-appimageTools.wrapType2 {
-  inherit pname version src;
-  nativeBuildInputs = [ makeWrapper ];
-
-  extraInstallCommands = ''
-    install -m 444 -D ${appimageContents}/frame.desktop $out/share/applications/frame.desktop
-    install -m 444 -D ${appimageContents}/frame.png \
-      $out/share/icons/hicolor/512x512/apps/frame.png
-    wrapProgram "$out/bin/${pname}" \
-       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
-
-    substituteInPlace $out/share/applications/frame.desktop \
-      --replace 'Exec=AppRun' 'Exec=${pname}'
-  '';
-
-  meta = {
-    description = "Native web3 interface that lets you sign data, securely manage accounts and transparently interact with dapps via web3 protocols like Ethereum and IPFS";
-    homepage = "https://frame.sh/";
-    downloadPage = "https://github.com/floating/frame/releases";
-    license = lib.licenses.gpl3Only;
-    platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ nook ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 00bc6b45c62e..4383cc957067 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -964,6 +964,7 @@ mapAliases {
   fped = throw "'fped' has been removed, as it is unmaintained upstream and depends on GTK 2. Consider using 'kicad' instead."; # Added 2026-05-22
   fractal-next = throw "'fractal-next' has been renamed to/replaced by 'fractal'"; # Converted to throw 2025-10-27
   framac = warnAlias "'framac' has been renamed to 'frama-c'" frama-c; # Added 2026-04-24
+  framesh = throw "'framesh' has been removed because it has been archived upstream on 2026-10-22"; # Added 2026-10-23
   framework-system-tools = throw "'framework-system-tools' has been renamed to/replaced by 'framework-tool'"; # Converted to throw 2025-10-27
   francis = throw "'francis' has been renamed to/replaced by 'kdePackages.francis'"; # Converted to throw 2025-10-27
   freebsdCross = throw "'freebsdCross' has been renamed to/replaced by 'freebsd'"; # Converted to throw 2025-10-27
