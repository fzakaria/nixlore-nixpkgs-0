From: "Matthew Brunelle" <ciferkey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fishPlugins.tide: 6.2.0 -> 7.1.2
Date: Thu, 01 Oct 2026 19:41:02 +0000
Message-ID: <569146.patch.31dd2017c18c@nixpkgs.nixlore.dev>
In-Reply-To: <569146@nixpkgs.nixlore.dev>
References: <569146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569146/commits/31dd2017c18c961f69a60e5b5bda954a24678557
X-GitHub-Login: ciferkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/fish/plugins/tide.nix | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/shells/fish/plugins/tide.nix b/pkgs/shells/fish/plugins/tide.nix
index e53f0cdaf3de..e109d825bdbe 100644
--- a/pkgs/shells/fish/plugins/tide.nix
+++ b/pkgs/shells/fish/plugins/tide.nix
@@ -2,19 +2,20 @@
   lib,
   buildFishPlugin,
   fetchFromGitHub,
+  nix-update-script,
 }:
 
 # Due to a quirk in tide breaking wrapFish, we need to add additional commands in the config.fish
 # Refer to the following comment to get you setup: https://github.com/NixOS/nixpkgs/pull/201646#issuecomment-1320893716
 buildFishPlugin rec {
   pname = "tide";
-  version = "6.2.0";
+  version = "7.1.2";
 
   src = fetchFromGitHub {
-    owner = "IlanCosman";
+    owner = "plttn";
     repo = "tide";
     rev = "v${version}";
-    hash = "sha256-1ApDjBUZ1o5UyfQijv9a3uQJ/ZuQFfpNmHiDWzoHyuw=";
+    hash = "sha256-R2oIGbDPF81NurJ5R2Jos6P5mxYTyb1n1cpI1AZ35H4=";
   };
 
   #buildFishplugin will only move the .fish files, but tide has a tide configure function
@@ -22,10 +23,13 @@ buildFishPlugin rec {
     cp -R functions/tide $out/share/fish/vendor_functions.d/
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Ultimate Fish prompt";
-    homepage = "https://github.com/IlanCosman/tide";
+    homepage = "https://github.com/plttn/tide";
+    changelog = "https://github.com/plttn/tide/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.jocelynthode ];
+    maintainers = [ lib.maintainers.ciferkey ];
   };
 }
