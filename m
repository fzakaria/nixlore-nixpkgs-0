From: =?utf-8?q?Alejandro_Mart=C3=ADnez?= <zen@itram.es>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitwarden-desktop: disable coredumps on Linux
Date: Mon, 09 Mar 2026 22:50:30 +0000
Message-ID: <498376.patch.3df7af7263ee@nixpkgs.nixlore.dev>
In-Reply-To: <498376@nixpkgs.nixlore.dev>
References: <498376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498376/commits/3df7af7263ee28ff5b1d4c1bba5631c0c1f812b7
X-GitHub-Login: zenitraM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitwarden-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/bi/bitwarden-desktop/package.nix b/pkgs/by-name/bi/bitwarden-desktop/package.nix
index 48822d2e1e24..926bfdde293d 100644
--- a/pkgs/by-name/bi/bitwarden-desktop/package.nix
+++ b/pkgs/by-name/bi/bitwarden-desktop/package.nix
@@ -196,6 +196,7 @@ buildNpmPackage' rec {
     cp -r apps/desktop/dist/linux-*unpacked/{locales,resources{,.pak}} $out/opt/Bitwarden
 
     makeWrapper '${lib.getExe electron}' "$out/bin/bitwarden" \
+      --run "ulimit -c 0" \
       --add-flags $out/opt/Bitwarden/resources/app.asar \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
       --set-default ELECTRON_IS_DEV 0 \
