From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peertube: 7.2.3 -> 7.3.0
Date: Tue, 16 Sep 2025 16:01:51 +0000
Message-ID: <443185.c3299422899@nixpkgs.nixlore.dev>
In-Reply-To: <443185@nixpkgs.nixlore.dev>
References: <443185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443185#issuecomment-3299422899
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Check this patch:
```diff
commit a22a9ea50810ad3b72583ca8491a4e045bacc789
Refs: [tmp-01], 16.09-beta-772128-ga22a9ea50810
Author:     Izorkin <izorkin@elven.pw>
AuthorDate: Tue Sep 16 18:57:00 2025 +0300
Commit:     Izorkin <izorkin@elven.pw>
CommitDate: Tue Sep 16 18:57:00 2025 +0300

    peertube: 7.2.3 -> 7.3.0
---
 nixos/modules/services/web-apps/peertube.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
index 309d56e32567..8e237ae90a36 100644
--- a/nixos/modules/services/web-apps/peertube.nix
+++ b/nixos/modules/services/web-apps/peertube.nix
@@ -20,6 +20,7 @@ let
     NPM_CONFIG_CACHE = "/var/cache/peertube/.npm";
     NPM_CONFIG_PREFIX = cfg.package;
     HOME = cfg.package;
+    XDG_CACHE_HOME = "/var/cache/peertube";
     # Used for auto video transcription
     HF_HOME = "/var/cache/peertube/huggingface";
   };
@@ -443,6 +444,7 @@ in
           plugins = lib.mkDefault "/var/lib/peertube/storage/plugins/";
           client_overrides = lib.mkDefault "/var/lib/peertube/storage/client-overrides/";
           well_known = lib.mkDefault "/var/lib/peertube/storage/well_known/";
+          uploads = lib.mkDefault "/var/lib/peertube/storage/uploads/";
         };
         import = {
           videos = {
@@ -591,6 +593,7 @@ in
         # System Call Filtering
         SystemCallFilter = [
           ("~" + lib.concatStringsSep " " systemCallsList)
+          "fchown"
           "pipe"
           "pipe2"
         ];

```
And required update nginx configouration:
```diff
commit ed3dfcc83359d61ceb1933d5d4fb986d7e2f0958
Refs: [tmp-01], 16.09-beta-772129-ged3dfcc83359
Author:     Izorkin <izorkin@elven.pw>
AuthorDate: Tue Sep 16 18:59:44 2025 +0300
Commit:     Izorkin <izorkin@elven.pw>
CommitDate: Tue Sep 16 18:59:44 2025 +0300

    nixos/peertube: update nginx configuration
---
 nixos/modules/services/web-apps/peertube.nix | 67 +++++++++++++++++++++----------------------------------------------
 1 file changed, 21 insertions(+), 46 deletions(-)

diff --git a/nixos/modules/services/web-apps/peertube.nix b/nixos/modules/services/web-apps/peertube.nix
index 8e237ae90a36..795d0947ea9e 100644
--- a/nixos/modules/services/web-apps/peertube.nix
+++ b/nixos/modules/services/web-apps/peertube.nix
@@ -639,7 +639,6 @@ in

         locations."~ ^/api/v1/videos/(upload|([^/]+/studio/edit))$" = {
           tryFiles = "/dev/null @api";
-          root = cfg.settings.storage.tmp;
           priority = 1140;

           extraConfig = ''
@@ -647,18 +646,18 @@ in

             client_max_body_size 12G;
             add_header X-File-Maximum-Size 8G always;
+            proxy_request_buffering off;
           ''
           + nginxCommonHeaders;
         };

         locations."~ ^/api/v1/runners/jobs/[^/]+/(update|success)$" = {
           tryFiles = "/dev/null @api";
-          root = cfg.settings.storage.tmp;
           priority = 1150;

           extraConfig = ''
-            client_max_body_size 12G;
-            add_header X-File-Maximum-Size 8G always;
+            client_max_body_size 0;
+            proxy_request_buffering off;
           ''
           + nginxCommonHeaders;
         };
@@ -668,8 +667,8 @@ in
           priority = 1160;

           extraConfig = ''
-            client_max_body_size 6M;
-            add_header X-File-Maximum-Size 4M always;
+            client_max_body_size 12M;
+            add_header X-File-Maximum-Size 8M always;
           ''
           + nginxCommonHeaders;
         };
@@ -731,14 +730,6 @@ in
         };

         # Bypass PeerTube for performance reasons.
-        locations."~ ^/client/(assets/images/(icons/icon-36x36\\.png|icons/icon-48x48\\.png|icons/icon-72x72\\.png|icons/icon-96x96\\.png|icons/icon-144x144\\.png|icons/icon-192x192\\.png|icons/icon-512x512\\.png|logo\\.svg|favicon\\.png|default-playlist\\.jpg|default-avatar-account\\.png|default-avatar-account-48x48\\.png|default-avatar-video-channel\\.png|default-avatar-video-channel-48x48\\.png))$" =
-          {
-            tryFiles = "/client-overrides/$1 /client/$1 $1";
-            priority = 1310;
-
-            extraConfig = nginxCommonHeaders;
-          };
-
         locations."~ ^/client/(.*\\.(js|css|png|svg|woff2|otf|ttf|woff|eot))$" = {
           alias = "${cfg.package}/client/dist/$1";
           priority = 1320;
@@ -748,6 +739,14 @@ in
           + nginxCommonHeaders;
         };

+        locations."~ ^/client/(assets/images/(default-playlist\\.jpg|default-avatar-account\\.png|default-avatar-account-48x48\\.png|default-avatar-video-channel\\.png|default-avatar-video-channel-48x48\\.png))$" =
+          {
+            tryFiles = "/client-overrides/$1 /client/$1 $1";
+            priority = 1320;
+
+            extraConfig = nginxCommonHeaders;
+          };
+
         locations."^~ /download/" = {
           proxyPass = "http://peertube";
           priority = 1410;
@@ -802,14 +801,10 @@ in

         locations."^~ /static/redundancy/" = {
           tryFiles = "$uri @api";
-          root = cfg.settings.storage.redundancy;
+          alias = cfg.settings.storage.redundancy;
           priority = 1450;
           extraConfig = ''
-            set $peertube_limit_rate 800k;
-
-            if ($request_uri ~ -fragmented.mp4$) {
-              set $peertube_limit_rate 5M;
-            }
+            set $peertube_limit_rate 5M;

             if ($request_method = 'OPTIONS') {
               ${nginxCommonHeaders}
@@ -830,21 +825,15 @@ in

             limit_rate $peertube_limit_rate;
             limit_rate_after 5M;
-
-            rewrite ^/static/redundancy/(.*)$ /$1 break;
           '';
         };

         locations."^~ /static/streaming-playlists/" = {
           tryFiles = "$uri @api";
-          root = cfg.settings.storage.streaming_playlists;
+          alias = cfg.settings.storage.streaming_playlists;
           priority = 1460;
           extraConfig = ''
-            set $peertube_limit_rate 800k;
-
-            if ($request_uri ~ -fragmented.mp4$) {
-              set $peertube_limit_rate 5M;
-            }
+            set $peertube_limit_rate 5M;

             if ($request_method = 'OPTIONS') {
               ${nginxCommonHeaders}
@@ -865,21 +854,15 @@ in

             limit_rate $peertube_limit_rate;
             limit_rate_after 5M;
-
-            rewrite ^/static/streaming-playlists/(.*)$ /$1 break;
           '';
         };

         locations."^~ /static/web-videos/" = {
           tryFiles = "$uri @api";
-          root = cfg.settings.storage.web_videos;
+          alias = cfg.settings.storage.web_videos;
           priority = 1470;
           extraConfig = ''
-            set $peertube_limit_rate 800k;
-
-            if ($request_uri ~ -fragmented.mp4$) {
-              set $peertube_limit_rate 5M;
-            }
+            set $peertube_limit_rate 5M;

             if ($request_method = 'OPTIONS') {
               ${nginxCommonHeaders}
@@ -900,21 +883,15 @@ in

             limit_rate $peertube_limit_rate;
             limit_rate_after 5M;
-
-            rewrite ^/static/web-videos/(.*)$ /$1 break;
           '';
         };

         locations."^~ /static/webseed/" = {
           tryFiles = "$uri @api";
-          root = cfg.settings.storage.web_videos;
+          alias = cfg.settings.storage.web_videos;
           priority = 1480;
           extraConfig = ''
-            set $peertube_limit_rate 800k;
-
-            if ($request_uri ~ -fragmented.mp4$) {
-              set $peertube_limit_rate 5M;
-            }
+            set $peertube_limit_rate 5M;

             if ($request_method = 'OPTIONS') {
               ${nginxCommonHeaders}
@@ -935,8 +912,6 @@ in

             limit_rate $peertube_limit_rate;
             limit_rate_after 5M;
-
-            rewrite ^/static/webseed/(.*)$ /web-videos/$1 break;
           '';
         };
       };

```
