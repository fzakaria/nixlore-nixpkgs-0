From: "eyjhb" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/ntfy-sh: fix integer port used in proxyPass
Date: Sun, 18 Oct 2026 18:13:31 +0000
Message-ID: <575693.patch.34eb51150839@nixpkgs.nixlore.dev>
In-Reply-To: <575693@nixpkgs.nixlore.dev>
References: <575693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575693/commits/34eb511508394e2ff06cb3b9d0aa1965095833ea
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/ntfy-sh.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/misc/ntfy-sh.nix b/nixos/modules/services/misc/ntfy-sh.nix
index 4da025295a2b..205f8e00f968 100644
--- a/nixos/modules/services/misc/ntfy-sh.nix
+++ b/nixos/modules/services/misc/ntfy-sh.nix
@@ -109,7 +109,8 @@ in
 
       services.ntfy-sh.settings = {
         auth-file = lib.mkDefault "/var/lib/ntfy-sh/user.db";
-        listen-http = if cfg.nginx.enable then "[::1]:${cfg.nginx.port}" else lib.mkDefault "[::1]:2586";
+        listen-http =
+          if cfg.nginx.enable then "[::1]:${toString cfg.nginx.port}" else lib.mkDefault "[::1]:2586";
         attachment-cache-dir = lib.mkDefault "/var/lib/ntfy-sh/attachments";
         cache-file = lib.mkDefault "/var/lib/ntfy-sh/cache-file.db";
       };
@@ -152,7 +153,7 @@ in
           forceSSL = true;
 
           locations."/" = {
-            proxyPass = "http://[::1]:${cfg.nginx.port}";
+            proxyPass = "http://[::1]:${toString cfg.nginx.port}";
             proxyWebsockets = true;
             extraConfig = ''
               proxy_connect_timeout 3m;
