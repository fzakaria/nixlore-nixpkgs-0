From: "David ADLER" <david.adler@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: build obs-dvd-screensaver
Date: Mon, 23 Nov 2026 08:16:34 +0000
Message-ID: <592009.patch.32d47b7245d0@nixpkgs.nixlore.dev>
In-Reply-To: <592009@nixpkgs.nixlore.dev>
References: <592009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592009/commits/32d47b7245d0027ef9c3e634a604cdaf1943ca27
X-GitHub-Login: adavida
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../video/obs-studio/plugins/obs-dvd-screensaver.nix        | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver.nix b/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver.nix
index 6fda0dc19557..f1be6d890a9f 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-dvd-screensaver.nix
@@ -20,6 +20,12 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ obs-studio ];
 
+  postPatch = ''
+    substituteInPlace src/plugin-main.c \
+      --replace-fail 'obs_properties_add_button(props, S_RESET, T_RESET,' 'obs_properties_add_button2(props, S_RESET, T_RESET,' \
+      --replace-fail 'reset_logo_position);' 'reset_logo_position, NULL);'
+  '';
+
   meta = {
     description = "DVD screen saver for OBS Studio";
     homepage = "https://github.com/wimpysworld/obs-dvd-screensaver";
