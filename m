From: "Mistyttm" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] obs-scene-as-transition: 1.1.1 -> 1.3.1
Date: Sun, 22 Nov 2026 12:59:32 +0000
Message-ID: <591724.patch.d56fe9f307bb@nixpkgs.nixlore.dev>
In-Reply-To: <591724@nixpkgs.nixlore.dev>
References: <591724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591724/commits/d56fe9f307bb21605c3cbaf6f349197f9e8f4c22
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../obs-scene-as-transition/package.nix       | 24 ++++++++++++-------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition/package.nix b/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition/package.nix
index 4320ae94b97c..b0976151a8e6 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition/package.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-scene-as-transition/package.nix
@@ -7,15 +7,18 @@
   nix-update-script,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "obs-scene-as-transition";
-  version = "1.1.1";
+  version = "1.3.1";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
-    owner = "andilippi";
-    repo = "obs-scene-as-transition";
-    rev = "v${version}";
-    hash = "sha256-qeiJR68MqvhpzvY7yNnR6w77SvavlZTdbnGBWrd7iZM=";
+    owner = "StreamUPTips";
+    repo = "obs-streamup-scene-as-transition";
+    tag = finalAttrs.version;
+    hash = "sha256-98ny0ohfpJHAvXUoHcGGBKtmuO/n7NTwO0hbnSFjDn0=";
   };
 
   nativeBuildInputs = [ cmake ];
@@ -29,9 +32,12 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "OBS Studio plugin that will allow you to use a Scene as a transition";
-    homepage = "https://github.com/andilippi/obs-scene-as-transition";
-    maintainers = with lib.maintainers; [ flexiondotorg ];
+    homepage = "https://github.com/StreamUPTips/obs-streamup-scene-as-transition";
+    maintainers = with lib.maintainers; [
+      flexiondotorg
+      mistyttm
+    ];
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
   };
-}
+})
