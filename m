From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] teams/c3d2: drop
Date: Sat, 10 Jan 2026 19:08:29 +0000
Message-ID: <478787.patch.13969247bc78@nixpkgs.nixlore.dev>
In-Reply-To: <478787@nixpkgs.nixlore.dev>
References: <478787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478787/commits/13969247bc782ce988e99657cc003425b388893c
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix                              | 10 ----------
 nixos/modules/services/misc/portunus.nix               |  2 +-
 nixos/modules/services/web-apps/librespeed.nix         |  2 --
 nixos/modules/services/web-apps/pretalx.nix            |  2 +-
 nixos/tests/web-apps/pretalx.nix                       |  1 -
 pkgs/by-name/le/ledfx/package.nix                      |  1 -
 pkgs/by-name/li/librespeed-rust/package.nix            |  1 -
 .../ma/matrix-synapse-unwrapped/plugins/ldap3.nix      |  1 -
 pkgs/by-name/me/mediagoblin/package.nix                |  1 -
 pkgs/by-name/me/mediawiki/package.nix                  |  1 -
 pkgs/by-name/nc/ncpamixer/package.nix                  |  1 -
 pkgs/by-name/op/openwebrx/package.nix                  |  3 ---
 pkgs/by-name/po/portunus/package.nix                   |  1 -
 pkgs/by-name/pr/pretalx/package.nix                    |  1 -
 pkgs/servers/xmpp/prosody/default.nix                  |  1 -
 15 files changed, 2 insertions(+), 27 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index eafc8e1b3d04..79823042bd78 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -143,16 +143,6 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
-  c3d2 = {
-    members = [
-      astro
-      SuperSandro2000
-      oxapentane
-    ];
-    scope = "Maintain packages used in the C3D2 hackspace";
-    shortName = "c3d2";
-  };
-
   cachix = {
     # Verify additions to this team with at least one existing member of the team.
     members = [
diff --git a/nixos/modules/services/misc/portunus.nix b/nixos/modules/services/misc/portunus.nix
index 700d1a6871bb..590551b6fd55 100644
--- a/nixos/modules/services/misc/portunus.nix
+++ b/nixos/modules/services/misc/portunus.nix
@@ -313,5 +313,5 @@ in
     ];
   };
 
-  meta.maintainers = [ lib.maintainers.majewsky ] ++ lib.teams.c3d2.members;
+  meta.maintainers = [ lib.maintainers.majewsky ];
 }
diff --git a/nixos/modules/services/web-apps/librespeed.nix b/nixos/modules/services/web-apps/librespeed.nix
index 69728e93d6e4..d474fc23a532 100644
--- a/nixos/modules/services/web-apps/librespeed.nix
+++ b/nixos/modules/services/web-apps/librespeed.nix
@@ -440,6 +440,4 @@ in
       };
     };
   };
-
-  meta.maintainers = lib.teams.c3d2.members;
 }
diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
index 00ea66a4c82e..2e9514226bc1 100644
--- a/nixos/modules/services/web-apps/pretalx.nix
+++ b/nixos/modules/services/web-apps/pretalx.nix
@@ -31,7 +31,7 @@ in
 
 {
   meta = {
-    maintainers = with lib.maintainers; [ hexa ] ++ lib.teams.c3d2.members;
+    maintainers = with lib.maintainers; [ hexa ];
   };
 
   options.services.pretalx = {
diff --git a/nixos/tests/web-apps/pretalx.nix b/nixos/tests/web-apps/pretalx.nix
index c226d607ad00..7d6b11001368 100644
--- a/nixos/tests/web-apps/pretalx.nix
+++ b/nixos/tests/web-apps/pretalx.nix
@@ -2,7 +2,6 @@
 
 {
   name = "pretalx";
-  meta.maintainers = lib.teams.c3d2.members;
 
   nodes = {
     pretalx =
diff --git a/pkgs/by-name/le/ledfx/package.nix b/pkgs/by-name/le/ledfx/package.nix
index 4d4ac302d230..15635bf65f28 100644
--- a/pkgs/by-name/le/ledfx/package.nix
+++ b/pkgs/by-name/le/ledfx/package.nix
@@ -85,7 +85,6 @@ python3.pkgs.buildPythonApplication rec {
     homepage = "https://github.com/LedFx/LedFx";
     changelog = "https://github.com/LedFx/LedFx/blob/${version}/CHANGELOG.rst";
     license = lib.licenses.gpl3Only;
-    teams = [ lib.teams.c3d2 ];
     mainProgram = "ledfx";
   };
 }
diff --git a/pkgs/by-name/li/librespeed-rust/package.nix b/pkgs/by-name/li/librespeed-rust/package.nix
index 345526b093d2..542d7595e5d5 100644
--- a/pkgs/by-name/li/librespeed-rust/package.nix
+++ b/pkgs/by-name/li/librespeed-rust/package.nix
@@ -30,7 +30,6 @@ rustPlatform.buildRustPackage rec {
     description = "Very lightweight speed test implementation in Rust";
     homepage = "https://github.com/librespeed/speedtest-rust";
     license = lib.licenses.lgpl3Plus;
-    teams = with lib.teams; [ c3d2 ];
     mainProgram = "librespeed-rs";
   };
 }
diff --git a/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/ldap3.nix b/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/ldap3.nix
index c520f6e30e51..2ff859d2977c 100644
--- a/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/ldap3.nix
+++ b/pkgs/by-name/ma/matrix-synapse-unwrapped/plugins/ldap3.nix
@@ -41,6 +41,5 @@ buildPythonPackage rec {
     description = "LDAP3 auth provider for Synapse";
     homepage = "https://github.com/matrix-org/matrix-synapse-ldap3";
     license = lib.licenses.asl20;
-    teams = [ lib.teams.c3d2 ];
   };
 }
diff --git a/pkgs/by-name/me/mediagoblin/package.nix b/pkgs/by-name/me/mediagoblin/package.nix
index 43cc073f3ded..e24dce1a74f2 100644
--- a/pkgs/by-name/me/mediagoblin/package.nix
+++ b/pkgs/by-name/me/mediagoblin/package.nix
@@ -175,6 +175,5 @@ python.pkgs.buildPythonApplication rec {
     description = "Free software media publishing platform that anyone can run";
     homepage = "https://mediagoblin.org/";
     license = lib.licenses.agpl3Plus;
-    teams = [ lib.teams.c3d2 ];
   };
 }
diff --git a/pkgs/by-name/me/mediawiki/package.nix b/pkgs/by-name/me/mediawiki/package.nix
index 1d5a58c1ecec..b3520657ab0d 100644
--- a/pkgs/by-name/me/mediawiki/package.nix
+++ b/pkgs/by-name/me/mediawiki/package.nix
@@ -40,6 +40,5 @@ stdenvNoCC.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     homepage = "https://www.mediawiki.org/";
     platforms = lib.platforms.all;
-    teams = [ lib.teams.c3d2 ];
   };
 }
diff --git a/pkgs/by-name/nc/ncpamixer/package.nix b/pkgs/by-name/nc/ncpamixer/package.nix
index 58559d74d03b..55ce98bc7f2a 100644
--- a/pkgs/by-name/nc/ncpamixer/package.nix
+++ b/pkgs/by-name/nc/ncpamixer/package.nix
@@ -61,7 +61,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/fulhax/ncpamixer";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    teams = [ lib.teams.c3d2 ];
     mainProgram = "ncpamixer";
   };
 }
diff --git a/pkgs/by-name/op/openwebrx/package.nix b/pkgs/by-name/op/openwebrx/package.nix
index 4707d53e4e27..9f8872f01847 100644
--- a/pkgs/by-name/op/openwebrx/package.nix
+++ b/pkgs/by-name/op/openwebrx/package.nix
@@ -40,7 +40,6 @@ let
       homepage = "https://github.com/jketterl/js8py";
       description = "Library to decode the output of the js8 binary of JS8Call";
       license = lib.licenses.gpl3Only;
-      teams = with lib.teams; [ c3d2 ];
     };
   };
 
@@ -83,7 +82,6 @@ let
       description = "Set of connectors that are used by OpenWebRX to interface with SDR hardware";
       license = lib.licenses.gpl3Only;
       platforms = lib.platforms.unix;
-      teams = with lib.teams; [ c3d2 ];
     };
   };
 
@@ -136,6 +134,5 @@ python3Packages.buildPythonApplication rec {
     description = "Simple DSP library and command-line tool for Software Defined Radio";
     mainProgram = "openwebrx";
     license = lib.licenses.gpl3Only;
-    teams = with lib.teams; [ c3d2 ];
   };
 }
diff --git a/pkgs/by-name/po/portunus/package.nix b/pkgs/by-name/po/portunus/package.nix
index 34a305a3affc..85292a547482 100644
--- a/pkgs/by-name/po/portunus/package.nix
+++ b/pkgs/by-name/po/portunus/package.nix
@@ -29,6 +29,5 @@ buildGoModule rec {
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ majewsky ];
-    teams = [ lib.teams.c3d2 ];
   };
 }
diff --git a/pkgs/by-name/pr/pretalx/package.nix b/pkgs/by-name/pr/pretalx/package.nix
index 16422945d960..f5d0617dec69 100644
--- a/pkgs/by-name/pr/pretalx/package.nix
+++ b/pkgs/by-name/pr/pretalx/package.nix
@@ -43,7 +43,6 @@ let
     changelog = "https://docs.pretalx.org/changelog/#${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ hexa ];
-    teams = [ lib.teams.c3d2 ];
     platforms = lib.platforms.linux;
   };
 
diff --git a/pkgs/servers/xmpp/prosody/default.nix b/pkgs/servers/xmpp/prosody/default.nix
index 3641e8884f4d..a433993eb1f6 100644
--- a/pkgs/servers/xmpp/prosody/default.nix
+++ b/pkgs/servers/xmpp/prosody/default.nix
@@ -122,6 +122,5 @@ stdenv.mkDerivation (finalAttrs: {
       toastal
       mirror230469
     ];
-    teams = with lib.teams; [ c3d2 ];
   };
 })
