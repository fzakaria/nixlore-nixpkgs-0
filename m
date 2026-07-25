From: "Vagahbond" <pro@yoni-firroloni.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/services.ente: add accounts web app
Date: Sat, 25 Jul 2026 01:39:21 +0000
Message-ID: <545460.patch.9a9dd5a33c53@nixpkgs.nixlore.dev>
In-Reply-To: <545460@nixpkgs.nixlore.dev>
References: <545460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545460/commits/9a9dd5a33c5378f8699e98b14c09ae143eea4b2c
X-GitHub-Login: Vagahbond
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add virtual host configuration for albums sharing app, instead of
redirecting the album-set URL to the main app
---
 nixos/modules/services/web-apps/ente.nix | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/ente.nix b/nixos/modules/services/web-apps/ente.nix
index 0eda31d834a6..63d237350c4c 100644
--- a/nixos/modules/services/web-apps/ente.nix
+++ b/nixos/modules/services/web-apps/ente.nix
@@ -342,10 +342,17 @@ in
               '';
             };
           };
+          virtualHosts.${domainFor "albums"} = {
+            forceSSL = mkDefault true;
+            locations."/" = {
+              root = webPackage "albums";
+              tryFiles = "$uri $uri.html /index.html";
+              extraConfig = ''
+                add_header Access-Control-Allow-Origin 'https://${cfgWeb.domains.api}';
+              '';
+            };
+          };
           virtualHosts.${domainFor "photos"} = {
-            serverAliases = [
-              (domainFor "albums") # the albums app is shared with the photos frontend
-            ];
             forceSSL = mkDefault true;
             locations."/" = {
               root = webPackage "photos";
