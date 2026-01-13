From: "etwas" <ein@etwas.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-desktop: add applictionLanguage setting
Date: Tue, 13 Jan 2026 17:27:13 +0000
Message-ID: <479753.patch.5484f7c728c2@nixpkgs.nixlore.dev>
In-Reply-To: <479753@nixpkgs.nixlore.dev>
References: <479753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479753/commits/5484f7c728c2cf068b0d42725afd9ba56017b293
X-GitHub-Login: eetwas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/signal-desktop/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index d07c3b5b51f6..3f87541586aa 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -20,6 +20,8 @@
   # command line arguments which are always set e.g "--password-store=kwallet6"
   commandLineArgs ? "",
 
+  applicationLanguage ? "",
+
   withAppleEmojis ? false,
 }:
 let
@@ -231,6 +233,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper '${lib.getExe electron}' "$out/bin/signal-desktop" \
       --add-flags "$out/share/signal-desktop/app.asar" \
       --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
+      ${if applicationLanguage != "" then "--set-default LANGUAGE ${applicationLanguage}" else ""} \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
       --add-flags ${lib.escapeShellArg commandLineArgs}
 
