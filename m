From: "kronberger-droid" <kronberger@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sway-audio-idle-inhibit: 0.1.2 -> 0.2.0
Date: Sat, 09 Aug 2025 15:37:04 +0000
Message-ID: <432287.patch.248ad4fd840a@nixpkgs.nixlore.dev>
In-Reply-To: <432287@nixpkgs.nixlore.dev>
References: <432287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432287/commits/248ad4fd840ac1c9b273124624780021f440b5dd
X-GitHub-Login: kronberger-droid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  - Uses systemd/elogind Inhibit instead of wayland protocol
  - Remove wayland dependencies, add systemd dependency
  - Fixes issues with hidden surfaces not preventing idle
---
 pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix b/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix
index e4ae54623fbc..f30cfb5f98c1 100644
--- a/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix
+++ b/pkgs/by-name/sw/sway-audio-idle-inhibit/package.nix
@@ -6,32 +6,28 @@
   ninja,
   pkg-config,
   libpulseaudio,
-  wayland,
-  wayland-protocols,
-  wayland-scanner,
+  systemd,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sway-audio-idle-inhibit";
-  version = "0.1.2";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "ErikReider";
     repo = "SwayAudioIdleInhibit";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-6bdIkNosp/mzH5SiyK6Mox/z8kuFk5RLMmcFZ2VIi0g=";
+    hash = "sha256-AIK/2CPXWie72quzCcofZMQ7OVsggNm2Cq9PBJXKyhw=";
   };
 
   nativeBuildInputs = [
     meson
     ninja
     pkg-config
-    wayland-scanner
   ];
 
   buildInputs = [
     libpulseaudio
-    wayland
-    wayland-protocols
+    systemd
   ];
 
   meta = with lib; {
