From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] podman-desktop: enforce XDG_SESSION_TYPE=x11
Date: Sat, 21 Mar 2026 17:51:13 +0000
Message-ID: <502006.patch.1f368c1e71c1@nixpkgs.nixlore.dev>
In-Reply-To: <502006@nixpkgs.nixlore.dev>
References: <502006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502006/commits/1f368c1e71c1445d451679b4a578d20d3c958740
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

refs:
https://github.com/podman-desktop/podman-desktop/commit/a46458fdfd6c4ec2b0d9b01ca5e1457401c5083b
https://github.com/podman-desktop/podman-desktop/commit/d32b613358a06afe453ce74320f64fe73c1c4554
(cherry picked from commit 23a7d2e45ed7c5acdecc533b2bd5a715832fe6bc)
---
 pkgs/by-name/po/podman-desktop/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
index 5a7956372e55..db4f12a9c91f 100644
--- a/pkgs/by-name/po/podman-desktop/package.nix
+++ b/pkgs/by-name/po/podman-desktop/package.nix
@@ -125,6 +125,8 @@ stdenv.mkDerivation (finalAttrs: {
         wrapProgram "$out/Applications/${appName}.app/Contents/MacOS/${appName}" \
           ${commonWrapperArgs}
       ''
+      # Enforce X11 to avoid the Wayland dashboard issue.
+      # Revisit this once issue https://github.com/podman-desktop/podman-desktop/issues/14388 is resolved.
       + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
         mkdir -p "$out/share/lib/podman-desktop"
         cp -r dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/podman-desktop"
@@ -133,7 +135,7 @@ stdenv.mkDerivation (finalAttrs: {
 
         makeWrapper '${electron}/bin/electron' "$out/bin/podman-desktop" \
           --add-flags "$out/share/lib/podman-desktop/resources/app.asar" \
-          --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+          --set XDG_SESSION_TYPE 'x11' \
           ${commonWrapperArgs} \
           --inherit-argv0
       ''
