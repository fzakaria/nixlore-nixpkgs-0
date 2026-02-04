From: "Rin" <31785428+rin-senpai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vesktop: add flag to disable automatic gain control
Date: Wed, 04 Feb 2026 06:52:11 +0000
Message-ID: <486833.patch.957c31d3392a@nixpkgs.nixlore.dev>
In-Reply-To: <486833@nixpkgs.nixlore.dev>
References: <486833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486833/commits/957c31d3392ad019862743305752d582f3fb5ecd
X-GitHub-Login: rin-senpai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vesktop/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index 775c186e145d..45610085e928 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -147,7 +147,8 @@ stdenv.mkDerivation (finalAttrs: {
           --add-flags "\''${NIXOS_SPEECH:+--enable-speech-dispatcher}" \
         ''} \
         ${lib.optionalString withMiddleClickScroll "--add-flags \"--enable-blink-features=MiddleClickAutoscroll\""} \
-        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}"
+        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations --enable-wayland-ime=true}}" \
+        --add-flags "--disable-features=WebRtcAllowInputVolumeAdjustment"
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       makeWrapper $out/Applications/Vesktop.app/Contents/MacOS/Vesktop $out/bin/vesktop
