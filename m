From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlx-overlay-s: add desktop file
Date: Sun, 16 Nov 2025 11:13:45 +0000
Message-ID: <462194.patch.7dcab0c03018@nixpkgs.nixlore.dev>
In-Reply-To: <462194@nixpkgs.nixlore.dev>
References: <462194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462194/commits/7dcab0c03018f351a1fb238a47c2bbcf606c3149
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 85b7543b4ef331560fc4f31277f912df651f7ff5)
---
 pkgs/by-name/wl/wlx-overlay-s/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/wl/wlx-overlay-s/package.nix b/pkgs/by-name/wl/wlx-overlay-s/package.nix
index 597225f104b6..1a453117b8ae 100644
--- a/pkgs/by-name/wl/wlx-overlay-s/package.nix
+++ b/pkgs/by-name/wl/wlx-overlay-s/package.nix
@@ -76,9 +76,15 @@ rustPlatform.buildRustPackage rec {
   postPatch = ''
     substituteAllInPlace src/res/watch.yaml \
       --replace '"pactl"' '"${lib.getExe' pulseaudio "pactl"}"'
+    substituteInPlace wlx-overlay-s.desktop \
+      --replace 'Categories=Utility;' 'Categories=Utility;X-WiVRn-VR;'
 
     # TODO: src/res/keyboard.yaml references 'whisper_stt'
   '';
+  postInstall = ''
+    install -Dm644 wlx-overlay-s.desktop $out/share/applications/wlx-overlay-s.desktop
+    install -Dm644 wlx-overlay-s.svg $out/share/icons/hicolor/scalable/apps/wlx-overlay-s.svg
+  '';
 
   passthru = {
     tests.testVersion = testers.testVersion { package = wlx-overlay-s; };
