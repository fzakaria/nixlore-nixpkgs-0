From: "Artemis Tosini" <me@artem.ist>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mpv-unwrapped: add support for subrandr
Date: Fri, 06 Nov 2026 18:14:30 +0000
Message-ID: <584113.patch.81c8410a359f@nixpkgs.nixlore.dev>
In-Reply-To: <584113@nixpkgs.nixlore.dev>
References: <584113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584113/commits/81c8410a359fb0a5c70ac0673ebb88ed4b66f99e
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv-unwrapped/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/mp/mpv-unwrapped/package.nix b/pkgs/by-name/mp/mpv-unwrapped/package.nix
index be1b21676f77..e32e579e4b01 100644
--- a/pkgs/by-name/mp/mpv-unwrapped/package.nix
+++ b/pkgs/by-name/mp/mpv-unwrapped/package.nix
@@ -51,6 +51,7 @@
   rubberband,
   shaderc, # instead of spirv-cross
   stdenv,
+  subrandr,
   swift,
   testers,
   vapoursynth,
@@ -80,6 +81,7 @@
   rubberbandSupport ? true,
   sdl2Support ? false,
   sixelSupport ? false,
+  subrandrSupport ? true,
   vaapiSupport ? !stdenv.hostPlatform.isDarwin && (x11Support || waylandSupport),
   vapoursynthSupport ? false,
   vdpauSupport ? true,
@@ -143,6 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonEnable "sdl2-audio" sdl2Support)
     (lib.mesonEnable "sdl2-gamepad" sdl2Support)
     (lib.mesonEnable "sdl2-video" sdl2Support)
+    (lib.mesonEnable "subrandr" subrandrSupport)
   ];
 
   mesonAutoFeatures = "auto";
@@ -199,6 +202,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals rubberbandSupport [ rubberband ]
   ++ lib.optionals sdl2Support [ SDL2 ]
   ++ lib.optionals sixelSupport [ libsixel ]
+  ++ lib.optionals subrandrSupport [ subrandr ]
   ++ lib.optionals vaapiSupport [ libva ]
   ++ lib.optionals vapoursynthSupport [ vapoursynth ]
   ++ lib.optionals vdpauSupport [ libvdpau ]
