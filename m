From: "WheelsForReals" <WheelsForReals@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mpvScripts.buildLua: rename extraScripts arg to be more accurate
Date: Thu, 13 Nov 2025 02:04:30 +0000
Message-ID: <461114.patch.449f000a7e8f@nixpkgs.nixlore.dev>
In-Reply-To: <461114@nixpkgs.nixlore.dev>
References: <461114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461114/commits/449f000a7e8f12f4791315bd35561f16f4cb46f4
X-GitHub-Login: WheelsForReals
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/video/mpv/scripts/buildLua.nix       | 10 +++++-----
 pkgs/applications/video/mpv/scripts/cutter.nix         |  2 +-
 pkgs/applications/video/mpv/scripts/mpv-osc-tethys.nix |  2 +-
 pkgs/applications/video/mpv/scripts/quality-menu.nix   |  2 +-
 pkgs/applications/video/mpv/scripts/sponsorblock.nix   |  2 +-
 pkgs/applications/video/mpv/scripts/thumbnail.nix      |  2 +-
 6 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/video/mpv/scripts/buildLua.nix b/pkgs/applications/video/mpv/scripts/buildLua.nix
index 7e4b5b3882ce..d078790ee3cc 100644
--- a/pkgs/applications/video/mpv/scripts/buildLua.nix
+++ b/pkgs/applications/video/mpv/scripts/buildLua.nix
@@ -23,7 +23,7 @@ lib.makeOverridable (
     extendedBy (if lib.isFunction args then args else (_: args)) (
       {
         pname,
-        extraScripts ? [ ],
+        extraScriptsToCopy ? [ ],
         runtime-dependencies ? [ ],
         ...
       }@args:
@@ -59,8 +59,8 @@ lib.makeOverridable (
               echo "Script directory '${scriptPath}' does not contain 'main.lua'" >&2
               exit 1
             }
-            [ ${with builtins; toString (length extraScripts)} -eq 0 ] || {
-              echo "mpvScripts.buildLua does not support 'extraScripts'" \
+            [ ${with builtins; toString (length extraScriptsToCopy)} -eq 0 ] || {
+              echo "mpvScripts.buildLua does not support 'extraScriptsToCopy'" \
                    "when 'scriptPath' is a directory" >&2
               exit 1
             }
@@ -69,8 +69,8 @@ lib.makeOverridable (
           else
             install -m644 -Dt "${scriptsDir}" ${escaped scriptPath}
             ${lib.optionalString (
-              extraScripts != [ ]
-            ) ''cp -at "${scriptsDir}/" ${escapedList extraScripts}''}
+              extraScriptsToCopy != [ ]
+            ) ''cp -at "${scriptsDir}/" ${escapedList extraScriptsToCopy}''}
           fi
 
           runHook postInstall
diff --git a/pkgs/applications/video/mpv/scripts/cutter.nix b/pkgs/applications/video/mpv/scripts/cutter.nix
index b051c08a8547..ef18977c88a7 100644
--- a/pkgs/applications/video/mpv/scripts/cutter.nix
+++ b/pkgs/applications/video/mpv/scripts/cutter.nix
@@ -32,7 +32,7 @@ buildLua {
   '';
 
   passthru.scriptName = "cutter.lua";
-  extraScripts = [ "c_concat.sh" ];
+  extraScriptsToCopy = [ "c_concat.sh" ];
 
   postInstall = ''
     wrapProgram $out/share/mpv/scripts/c_concat.sh \
diff --git a/pkgs/applications/video/mpv/scripts/mpv-osc-tethys.nix b/pkgs/applications/video/mpv/scripts/mpv-osc-tethys.nix
index 6f0d6bddb4a4..eff4397616f9 100644
--- a/pkgs/applications/video/mpv/scripts/mpv-osc-tethys.nix
+++ b/pkgs/applications/video/mpv/scripts/mpv-osc-tethys.nix
@@ -8,7 +8,7 @@ buildLua (finalAttrs: {
   version = "0-unstable-2024-08-19";
 
   scriptPath = "osc_tethys.lua";
-  extraScripts = [ "mpv_thumbnail_script_server.lua" ];
+  extraScriptsToCopy = [ "mpv_thumbnail_script_server.lua" ];
 
   src = fetchFromGitHub {
     owner = "Zren";
diff --git a/pkgs/applications/video/mpv/scripts/quality-menu.nix b/pkgs/applications/video/mpv/scripts/quality-menu.nix
index 8c6f00240c19..e910cf1a9984 100644
--- a/pkgs/applications/video/mpv/scripts/quality-menu.nix
+++ b/pkgs/applications/video/mpv/scripts/quality-menu.nix
@@ -18,7 +18,7 @@ buildLua rec {
   };
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
-  extraScripts = lib.optional oscSupport "quality-menu-osc.lua";
+  extraScriptsToCopy = lib.optional oscSupport "quality-menu-osc.lua";
 
   meta = with lib; {
     description = "Userscript for MPV that allows you to change youtube video quality (ytdl-format) on the fly";
diff --git a/pkgs/applications/video/mpv/scripts/sponsorblock.nix b/pkgs/applications/video/mpv/scripts/sponsorblock.nix
index 0a9dadfaa7c6..5a4ebb998d45 100644
--- a/pkgs/applications/video/mpv/scripts/sponsorblock.nix
+++ b/pkgs/applications/video/mpv/scripts/sponsorblock.nix
@@ -39,7 +39,7 @@ buildLua {
       --replace-fail 'mp.find_config_file("scripts")' "\"$out/share/mpv/scripts\""
   '';
 
-  extraScripts = [ "sponsorblock_shared" ];
+  extraScriptsToCopy = [ "sponsorblock_shared" ];
 
   passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
 
diff --git a/pkgs/applications/video/mpv/scripts/thumbnail.nix b/pkgs/applications/video/mpv/scripts/thumbnail.nix
index a3ed87ee74a2..414fb67cb073 100644
--- a/pkgs/applications/video/mpv/scripts/thumbnail.nix
+++ b/pkgs/applications/video/mpv/scripts/thumbnail.nix
@@ -23,7 +23,7 @@ buildLua rec {
   dontBuild = false;
 
   scriptPath = "mpv_thumbnail_script_client_osc.lua";
-  extraScripts = [ "mpv_thumbnail_script_server.lua" ];
+  extraScriptsToCopy = [ "mpv_thumbnail_script_server.lua" ];
   passthru.scriptName = "mpv_thumbnail_script_{client_osc,server}.lua";
 
   meta = {
