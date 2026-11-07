From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mediatomb: drop obsolete gerbera config entries
Date: Sat, 07 Nov 2026 02:26:51 +0000
Message-ID: <584242.patch.3443e2bf994d@nixpkgs.nixlore.dev>
In-Reply-To: <584242@nixpkgs.nixlore.dev>
References: <584242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584242/commits/3443e2bf994de8615807d5ee92a5c5eaf8d9db79
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gerbera has warned about unused config entries since v3.0.0 (bd583ea4,
"Track unused config file entries", 2025-10-31). The module still emits
a bunch of MediaTomb-era stuff, so 3.2.1/3.3.0 log "Found extra config
file entry" on startup.

Drop:
- server/protocolInfo: removed in 5956e963, first released in v1.5.0
- import/online-content/YouTube: online services gone since v2.3.0
- common-script/playlist-script/import-script: versionremoved in 3.0.0,
  replaced by script-folder/import-function

Keep <home>, but add override="yes". That way, gerbera doesn't warn
when we pass --home (which we should keep doing for customCfg).

Assisted-by: pi-agent (deepseek-v4.1-flash-1017)
---
 nixos/modules/services/misc/mediatomb.nix | 21 +++++----------------
 1 file changed, 5 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/misc/mediatomb.nix b/nixos/modules/services/misc/mediatomb.nix
index 1b92947db696..edb388839029 100644
--- a/nixos/modules/services/misc/mediatomb.nix
+++ b/nixos/modules/services/misc/mediatomb.nix
@@ -85,7 +85,7 @@ let
           </ui>
           <name>${cfg.serverName}</name>
           <udn>uuid:${cfg.uuid}</udn>
-          <home>${cfg.dataDir}</home>
+          <home override="yes">${cfg.dataDir}</home>
           <interface>${cfg.interface}</interface>
           <webroot>${pkg}/share/${name}/web</webroot>
           <pc-directory upnp-hide="${lib.boolToYesNo cfg.pcDirectoryHide}"/>
@@ -94,7 +94,6 @@ let
               <database-file>${name}.db</database-file>
             </sqlite3>
           </storage>
-          <protocolInfo extend="${lib.boolToYesNo cfg.ps3Support}"/>
           ${lib.optionalString cfg.dsmSupport ''
             <custom-http-headers>
               <add header="X-User-Agent: redsonic"/>
@@ -120,11 +119,10 @@ let
           ${lib.concatMapStrings toMediaDirectory cfg.mediaDirectories}
           </autoscan>
           <scripting script-charset="UTF-8">
-            <common-script>${pkg}/share/${name}/js/common.js</common-script>
-            <playlist-script>${pkg}/share/${name}/js/playlists.js</playlist-script>
-            <virtual-layout type="builtin">
-              <import-script>${pkg}/share/${name}/js/import.js</import-script>
-            </virtual-layout>
+            <script-folder>
+              <common>${pkg}/share/${name}/js</common>
+            </script-folder>
+            <virtual-layout type="builtin"/>
           </scripting>
           <mappings>
             <extension-mimetype ignore-unknown="no">
@@ -178,15 +176,6 @@ let
               <treat mimetype="application/x-iso9660-image" as="dvd"/>
             </mimetype-contenttype>
           </mappings>
-          <online-content>
-            <YouTube enabled="no" refresh="28800" update-at-start="no" purge-after="604800" racy-content="exclude" format="mp4" hd="no">
-              <favorites user="${name}"/>
-              <standardfeed feed="most_viewed" time-range="today"/>
-              <playlists user="${name}"/>
-              <uploads user="${name}"/>
-              <standardfeed feed="recently_featured" time-range="today"/>
-            </YouTube>
-          </online-content>
         </import>
         ${transcodingConfig}
       </config>
