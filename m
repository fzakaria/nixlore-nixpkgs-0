From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/pretix: fix proxy settings, fix location regex
Date: Wed, 18 Nov 2026 21:08:24 +0000
Message-ID: <590072.patch.9cfa10890073@nixpkgs.nixlore.dev>
In-Reply-To: <590072@nixpkgs.nixlore.dev>
References: <590072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590072/commits/9cfa1089007329c9cd57fc0e6c2eb8b717c540c0
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In particular X-Forwarded-For is not handled correctly in Pretix for
chained reverse proxies.

https://pretix.eu/about/de/blog/20261117-release-2026-9-2-pretixscan-wordpress-widget/

Also fix location regex for anchoring.
---
 nixos/modules/services/web-apps/pretix.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/pretix.nix b/nixos/modules/services/web-apps/pretix.nix
index 9649f98349f8..4d95477eeee4 100644
--- a/nixos/modules/services/web-apps/pretix.nix
+++ b/nixos/modules/services/web-apps/pretix.nix
@@ -430,7 +430,6 @@ in
         enable = true;
         recommendedGzipSettings = mkDefault true;
         recommendedOptimisation = mkDefault true;
-        recommendedProxySettings = mkDefault true;
         recommendedTlsSettings = mkDefault true;
         upstreams.pretix.servers."unix:/run/pretix/pretix.sock" = { };
         virtualHosts.${cfg.nginx.domain} = {
@@ -440,7 +439,14 @@ in
             more_set_headers X-Content-Type-Options nosniff;
           '';
           locations = {
-            "/".proxyPass = "http://pretix";
+            "/" = {
+              proxyPass = "http://pretix";
+              extraConfig = ''
+                proxy_set_header Host $host;
+                proxy_set_header X-Forwarded-For $remote_addr;
+                proxy_set_header X-Forwarded-Proto $scheme;
+              '';
+            };
             "/media/" = {
               alias = "${cfg.settings.pretix.datadir}/media/";
               extraConfig = ''
@@ -448,7 +454,7 @@ in
                 expires 7d;
               '';
             };
-            "^~ (/media/(cachedfiles|invoices)|/static/(staticfiles.json|CACHE/manifest.json))" = {
+            "~ ^/(media/(cachedfiles|invoices)|static/(staticfiles\\.json|CACHE/manifest\\.json))" = {
               extraConfig = ''
                 deny all;
                 return 404;
