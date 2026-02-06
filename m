From: "Andy Zhang" <1329212+zh4ngx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beeper: fix debug logging
Date: Fri, 06 Feb 2026 00:45:19 +0000
Message-ID: <487484.patch.f438287f9f20@nixpkgs.nixlore.dev>
In-Reply-To: <487484@nixpkgs.nixlore.dev>
References: <487484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487484/commits/f438287f9f2088468b59d84a374041dd729f6123
X-GitHub-Login: zh4ngx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- add NODE_ENV and ELECTRON_ENABLE_LOGGING flags
---
 pkgs/by-name/be/beeper/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/be/beeper/package.nix b/pkgs/by-name/be/beeper/package.nix
index 2e9cf71d09c7..6a70f677e78c 100644
--- a/pkgs/by-name/be/beeper/package.nix
+++ b/pkgs/by-name/be/beeper/package.nix
@@ -48,7 +48,9 @@ appimageTools.wrapAppImage {
     . ${makeWrapper}/nix-support/setup-hook
     wrapProgram $out/bin/beeper \
       --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}} --no-update" \
-      --set APPIMAGE beeper
+      --set APPIMAGE beeper \
+      --set NODE_ENV production \
+      --set ELECTRON_ENABLE_LOGGING false \
   '';
 
   passthru = {
