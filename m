From: "Thejesh" <35212698+thejesh23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/httpd: skip per-vhost logs when logFormat is "none"
Date: Sat, 07 Nov 2026 21:11:50 +0000
Message-ID: <584694.patch.91a3ac3227fd@nixpkgs.nixlore.dev>
In-Reply-To: <584694@nixpkgs.nixlore.dev>
References: <584694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584694/commits/91a3ac3227fdf25433d3de1b0fd49ca9ba800f59
X-GitHub-Login: thejesh23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

logPerVirtualHost defaults to true, so every virtual host still got its
own access and error log, which also isn't rotated in this case. Honour
"none" for these too, as the option documentation says it disables
access logging entirely.

Assisted-by: Claude Code (claude-opus-5-5)
---
 nixos/modules/services/web-servers/apache-httpd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index 5575fb1a3b6a..fd25bd44be61 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -282,7 +282,7 @@ let
         );
     in
     ''
-      ${optionalString cfg.logPerVirtualHost ''
+      ${optionalString (cfg.logPerVirtualHost && cfg.logFormat != "none") ''
         ErrorLog ${cfg.logDir}/error-${escapeFileName hostOpts.hostName}.log
         CustomLog ${cfg.logDir}/access-${escapeFileName hostOpts.hostName}.log ${hostOpts.logFormat}
       ''}
