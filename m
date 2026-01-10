From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] teams/lumiguide: drop
Date: Sat, 10 Jan 2026 21:22:52 +0000
Message-ID: <478825.patch.93987bd83903@nixpkgs.nixlore.dev>
In-Reply-To: <478825@nixpkgs.nixlore.dev>
References: <478825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478825/commits/93987bd8390344e38dd5bb707a1162cb379d71bd
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix                            | 9 ---------
 pkgs/by-name/es/esptool/package.nix                  | 1 -
 pkgs/by-name/pi/picoscope/package.nix                | 2 +-
 pkgs/development/python-modules/openrazer/common.nix | 1 -
 pkgs/os-specific/linux/it87/default.nix              | 1 -
 5 files changed, 1 insertion(+), 13 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 32025edc554d..7afabac06532 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -612,15 +612,6 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
-  lumiguide = {
-    # Verify additions by approval of an already existing member of the team.
-    members = [
-      lucus16
-    ];
-    scope = "Group registration for LumiGuide employees who collectively maintain packages.";
-    shortName = "Lumiguide employees";
-  };
-
   lumina = {
     github = "lumina";
     enableFeatureFreezePing = true;
diff --git a/pkgs/by-name/es/esptool/package.nix b/pkgs/by-name/es/esptool/package.nix
index 412a00946b52..9b60852f3b9d 100644
--- a/pkgs/by-name/es/esptool/package.nix
+++ b/pkgs/by-name/es/esptool/package.nix
@@ -119,7 +119,6 @@ python3Packages.buildPythonApplication rec {
       dezgeg
       dotlambda
     ];
-    teams = [ lib.teams.lumiguide ];
     platforms = with lib.platforms; linux ++ darwin;
     mainProgram = "esptool";
   };
diff --git a/pkgs/by-name/pi/picoscope/package.nix b/pkgs/by-name/pi/picoscope/package.nix
index d1c04fda0f14..faa6999bdbd4 100644
--- a/pkgs/by-name/pi/picoscope/package.nix
+++ b/pkgs/by-name/pi/picoscope/package.nix
@@ -108,7 +108,7 @@ stdenv.mkDerivation {
 
   meta = {
     homepage = "https://www.picotech.com/downloads/linux";
-    maintainers = with lib.maintainers; [ wirew0rm ] ++ lib.teams.lumiguide.members;
+    maintainers = with lib.maintainers; [ wirew0rm ];
     platforms = [ "x86_64-linux" ];
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
diff --git a/pkgs/development/python-modules/openrazer/common.nix b/pkgs/development/python-modules/openrazer/common.nix
index c202ca374613..a2ab448303e8 100644
--- a/pkgs/development/python-modules/openrazer/common.nix
+++ b/pkgs/development/python-modules/openrazer/common.nix
@@ -14,7 +14,6 @@ rec {
     homepage = "https://openrazer.github.io/";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ evanjs ];
-    teams = [ lib.teams.lumiguide ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/os-specific/linux/it87/default.nix b/pkgs/os-specific/linux/it87/default.nix
index a445e84df613..005399e7200f 100644
--- a/pkgs/os-specific/linux/it87/default.nix
+++ b/pkgs/os-specific/linux/it87/default.nix
@@ -41,6 +41,5 @@ stdenv.mkDerivation rec {
       "x86_64-linux"
       "i686-linux"
     ];
-    teams = [ lib.teams.lumiguide ];
   };
 }
