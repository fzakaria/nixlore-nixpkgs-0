From: "Patrick Hobusch" <patrick@hobusch.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] clickup: enable WebRTCPipeWireCapturer for screen sharing
Date: Sun, 01 Feb 2026 07:41:11 +0000
Message-ID: <485860.patch.9ad9c562f42d@nixpkgs.nixlore.dev>
In-Reply-To: <485860@nixpkgs.nixlore.dev>
References: <485860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485860/commits/9ad9c562f42d4b746e9f6eb9dc60c07ed9611a8b
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Enable the WebRTCPipeWireCapturer Chromium feature flag on Wayland to
enable PipeWire-based screen sharing.
---
 pkgs/by-name/cl/clickup/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/clickup/package.nix b/pkgs/by-name/cl/clickup/package.nix
index d9d92ce54de6..dafef9c35ab6 100644
--- a/pkgs/by-name/cl/clickup/package.nix
+++ b/pkgs/by-name/cl/clickup/package.nix
@@ -48,7 +48,7 @@ stdenvNoCC.mkDerivation {
       --replace-fail 'Icon=desktop' 'Icon=clickup'
 
     wrapProgram $out/bin/${pname} \
-      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}} --no-update"
+      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations,WebRTCPipeWireCapturer}} --no-update"
 
     runHook postInstall
   '';
