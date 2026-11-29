From: "Jean-Baptiste Giraudeau" <jb@giraudeau.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/nginx: setup logrotate to send kill USR1 signal only once
Date: Sun, 29 Nov 2026 14:17:55 +0000
Message-ID: <595052.patch.fa050bd5d5e1@nixpkgs.nixlore.dev>
In-Reply-To: <595052@nixpkgs.nixlore.dev>
References: <595052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595052/commits/fa050bd5d5e11eb58db9503236756d30549e7e86
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

by setting `sharedscripts = true` so that nginx receive
the kill USR1 signal only once at the end, instead of once per log file.

(cherry picked from commit e32b3af849f4e3d4e8b691368a7246f6bd636a73)
---
 nixos/modules/services/web-servers/nginx/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 6338d4fca38d..43b2a60c91ca 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -1706,6 +1706,8 @@ in
       rotate = 26;
       compress = true;
       delaycompress = true;
+      # Run postrotate script only once after rotation of all log files:
+      sharedscripts = true;
       postrotate = "[ ! -f /var/run/nginx/nginx.pid ] || kill -USR1 `cat /var/run/nginx/nginx.pid`";
     };
   };
