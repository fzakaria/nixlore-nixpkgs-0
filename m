From: "Patrick Hobusch" <patrick@hobusch.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clickup: enable WebRTCPipeWireCapturer for screen sharing
Date: Thu, 15 Jan 2026 14:53:13 +0000
Message-ID: <480386.patch.6b9218daaa78@nixpkgs.nixlore.dev>
In-Reply-To: <480386@nixpkgs.nixlore.dev>
References: <480386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480386/commits/6b9218daaa783f8435f3c396eee4fb67a1a05082
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable the WebRTCPipeWireCapturer Chromium feature flag on Wayland to
enable PipeWire-based screen sharing.
---
 pkgs/by-name/cl/clickup/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clickup/package.nix b/pkgs/by-name/cl/clickup/package.nix
index fe6a05d37577..52c0ba613abf 100644
--- a/pkgs/by-name/cl/clickup/package.nix
+++ b/pkgs/by-name/cl/clickup/package.nix
@@ -48,7 +48,7 @@ stdenvNoCC.mkDerivation {
       --replace-fail 'Icon=desktop' 'Icon=clickup'
 
     wrapProgram $out/bin/${pname} \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}} --no-update"
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations,WebRTCPipeWireCapturer}} --no-update"
 
     runHook postInstall
   '';
