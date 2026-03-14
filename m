From: "marcelarie" <googlillo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protonmail-desktop: add X11 fallback
Date: Sat, 14 Mar 2026 17:57:44 +0000
Message-ID: <499876.patch.56eb3638ffad@nixpkgs.nixlore.dev>
In-Reply-To: <499876@nixpkgs.nixlore.dev>
References: <499876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499876/commits/56eb3638ffad95fa3fd9f7aa6aea4a71fc20f1ea
X-GitHub-Login: marcelmanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add PROTONMAIL_FORCE_X11 env var to force X11/XWayland for users experiencing Wayland segfaults
---
 pkgs/by-name/pr/protonmail-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pr/protonmail-desktop/package.nix b/pkgs/by-name/pr/protonmail-desktop/package.nix
index 24624b16f18e..2c2b3e9ea77e 100644
--- a/pkgs/by-name/pr/protonmail-desktop/package.nix
+++ b/pkgs/by-name/pr/protonmail-desktop/package.nix
@@ -78,6 +78,7 @@ stdenv.mkDerivation {
     makeWrapper ${lib.getExe electron} $out/bin/${mainProgram} \
       --add-flags $out/share/proton-mail/app.asar \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+      --add-flags "\''${PROTONMAIL_FORCE_X11:+--ozone-platform=x11}" \
       --set-default ELECTRON_FORCE_IS_PACKAGED 1 \
       --set-default ELECTRON_IS_DEV 0 \
       --inherit-argv0
