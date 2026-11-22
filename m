From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] obs-scene-as-transition: add update script
Date: Sun, 22 Nov 2026 12:59:31 +0000
Message-ID: <591724.patch.ace7b0fc0e4a@nixpkgs.nixlore.dev>
In-Reply-To: <591724@nixpkgs.nixlore.dev>
References: <591724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591724/commits/ace7b0fc0e4ad09ccc498b0d577f604b2fa4313f
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obs-studio/plugins/obs-scene-as-transition/package.nix     | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition/package.nix
index 02cdbd70125c..4320ae94b97c 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   cmake,
   obs-studio,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation rec {
@@ -24,6 +25,8 @@ stdenv.mkDerivation rec {
     rm -rf $out/obs-plugins $out/data
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "OBS Studio plugin that will allow you to use a Scene as a transition";
     homepage = "https://github.com/andilippi/obs-scene-as-transition";
