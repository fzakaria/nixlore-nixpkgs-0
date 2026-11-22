From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] obs-studio-plugins.obs-browser-transition: fix build with OBS 33
Date: Sun, 22 Nov 2026 13:48:06 +0000
Message-ID: <591735.patch.2dbe1c635ad4@nixpkgs.nixlore.dev>
In-Reply-To: <591735@nixpkgs.nixlore.dev>
References: <591735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591735/commits/2dbe1c635ad48f6c05df92545bb5f160bbb47ba2
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../video/obs-studio/plugins/obs-browser-transition.nix        | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-browser-transition.nix b/pkgs/applications/video/obs-studio/plugins/obs-browser-transition.nix
index 63b5a7d1b2f2..93f2c245a703 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-browser-transition.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-browser-transition.nix
@@ -21,6 +21,9 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
   buildInputs = [ obs-studio ];
 
+  # obs_source_set_monitoring_type is deprecated since OBS 33
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=deprecated-declarations";
+
   postInstall = ''
     rm -rf $out/obs-plugins $out/data
   '';
