From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/19] nixosTests.mpd: don't explicitly set default musicDirectory
Date: Thu, 30 Oct 2025 13:12:49 +0000
Message-ID: <456989.patch.97e96b7f45e1@nixpkgs.nixlore.dev>
In-Reply-To: <456989@nixpkgs.nixlore.dev>
References: <456989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456989/commits/97e96b7f45e1762cfe197e1a89ed96c48c099dba
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/mpd.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/nixos/tests/mpd.nix b/nixos/tests/mpd.nix
index 347bcff1b829..9fe1579169d4 100644
--- a/nixos/tests/mpd.nix
+++ b/nixos/tests/mpd.nix
@@ -9,11 +9,10 @@ let
     meta.license = lib.licenses.cc-by-sa-40;
   };
 
-  defaultMpdCfg = rec {
+  defaultMpdCfg = {
     user = "mpd";
     group = "mpd";
     dataDir = "/var/lib/mpd";
-    musicDirectory = "${dataDir}/music";
     enable = true;
   };
 
@@ -21,7 +20,7 @@ let
     {
       user,
       group,
-      musicDirectory,
+      dataDir,
     }:
     {
       description = "Sets up the music file(s) for MPD to use.";
@@ -29,7 +28,7 @@ let
       after = [ "mpd.service" ];
       wantedBy = [ "default.target" ];
       script = ''
-        cp ${track} ${musicDirectory}
+        cp ${track} ${dataDir}/music
       '';
       serviceConfig = {
         User = user;
@@ -68,7 +67,7 @@ in
               }
             '';
           };
-          musicService = musicService { inherit (defaultMpdCfg) user group musicDirectory; };
+          musicService = musicService { inherit (defaultMpdCfg) user group dataDir; };
         })
         { networking.firewall.allowedTCPPorts = [ 6600 ]; }
       ];
@@ -86,7 +85,7 @@ in
             '';
           };
 
-          musicService = musicService { inherit (defaultMpdCfg) user group musicDirectory; };
+          musicService = musicService { inherit (defaultMpdCfg) user group dataDir; };
         })
         {
           services.pulseaudio = {
