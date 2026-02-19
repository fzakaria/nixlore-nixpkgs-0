From: "Erez Abrams" <erez.m.israeli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beeper: fix debug logging as per #486164
Date: Thu, 19 Feb 2026 23:31:22 +0000
Message-ID: <492300.patch.2385bb1e2bc4@nixpkgs.nixlore.dev>
In-Reply-To: <492300@nixpkgs.nixlore.dev>
References: <492300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492300/commits/2385bb1e2bc4ef7e423381e0a3744ff0f77e4c18
X-GitHub-Login: eiis1000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Redirects stdout to /dev/null as there's no way to control the logging level and logs are written to a file anyways.
---
 pkgs/by-name/be/beeper/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index 4d30cc8113e4..7a7c58993ff8 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -48,7 +48,8 @@ appimageTools.wrapAppImage {
     . ${makeWrapper}/nix-support/setup-hook
     wrapProgram $out/bin/beeper \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}} --no-update" \
-      --set APPIMAGE beeper
+      --set APPIMAGE beeper \
+      --run 'exec >/dev/null' # as recommended in #486164
   '';
 
   passthru = {
