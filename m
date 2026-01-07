From: "diamondburned" <diamond@libdb.so>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dokuwiki: fix caddy route rewrite for /_detail
Date: Wed, 07 Jan 2026 07:01:16 +0000
Message-ID: <477650.patch.bdcf325fe11d@nixpkgs.nixlore.dev>
In-Reply-To: <477650@nixpkgs.nixlore.dev>
References: <477650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477650/commits/bdcf325fe11d66006dff42395e85821d9526fd20
X-GitHub-Login: diamondburned
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/dokuwiki.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/dokuwiki.nix b/nixos/modules/services/web-apps/dokuwiki.nix
index 74c2b2a5a15c..d1c0d2103522 100644
--- a/nixos/modules/services/web-apps/dokuwiki.nix
+++ b/nixos/modules/services/web-apps/dokuwiki.nix
@@ -609,9 +609,9 @@ in
               rewrite @allow_media /lib/exe/fetch.php?media=/{http.regexp.path.1}
 
               @allow_detail   {
-                path /_detail*
+                path_regexp path ^/_detail/(.*)$
               }
-              rewrite @allow_detail /lib/exe/detail.php?media={path}
+              rewrite @allow_detail /lib/exe/detail.php?media=/{http.regexp.path.1}
 
               @allow_export   {
                 path /_export*
