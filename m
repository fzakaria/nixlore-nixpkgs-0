From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lm_sensors: final_attrs, update homepage
Date: Thu, 27 Aug 2026 17:05:17 +0000
Message-ID: <557107.patch.08a53c382a1e@nixpkgs.nixlore.dev>
In-Reply-To: <557107@nixpkgs.nixlore.dev>
References: <557107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557107/commits/08a53c382a1ef699deaad23b164a096d2babd4d3
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lm_sensors/package.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/lm/lm_sensors/package.nix b/pkgs/by-name/lm/lm_sensors/package.nix
index 8a9f26b830e6..25ed77ea8cf2 100644
--- a/pkgs/by-name/lm/lm_sensors/package.nix
+++ b/pkgs/by-name/lm/lm_sensors/package.nix
@@ -10,20 +10,14 @@
   rrdtool,
   sensord ? false,
 }:
-
-let
-  version = "3.6.2";
-  tag = "V" + lib.replaceStrings [ "." ] [ "-" ] version;
-
-in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "lm-sensors";
-  inherit version;
+  version = "3.6.2";
 
   src = fetchFromGitHub {
     owner = "hramrach"; # openSUSE fork used by openSUSE and Gentoo
     repo = "lm-sensors";
-    inherit tag;
+    tag = "V" + lib.replaceStrings [ "." ] [ "-" ] finalAttrs.version;
     hash = "sha256-EmS9H3TQac6bHs2G8t1C2cQNAjN13zPoKDysny6aTFw=";
   };
 
@@ -80,8 +74,8 @@ stdenv.mkDerivation {
   '';
 
   meta = {
-    homepage = "https://hwmon.wiki.kernel.org/lm_sensors.html";
-    changelog = "https://raw.githubusercontent.com/hramrach/lm-sensors/${tag}/CHANGES";
+    homepage = "https://archive.kernel.org/oldwiki/hwmon.wiki.kernel.org/lm_sensors.html";
+    changelog = "https://raw.githubusercontent.com/hramrach/lm-sensors/${finalAttrs.src.tag}/CHANGES";
     description = "Tools for reading hardware sensors - maintained fork";
     license = with lib.licenses; [
       lgpl21Plus
@@ -94,4 +88,4 @@ stdenv.mkDerivation {
     platforms = lib.platforms.linux;
     mainProgram = "sensors";
   };
-}
+})
