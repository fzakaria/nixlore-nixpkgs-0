From: "Proesmans Bert" <bproesmans@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/caddy: Fix string conversion for http and https ports
Date: Mon, 06 Apr 2026 14:21:28 +0000
Message-ID: <507283.patch.e1fbaa4490c7@nixpkgs.nixlore.dev>
In-Reply-To: <507283@nixpkgs.nixlore.dev>
References: <507283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507283/commits/e1fbaa4490c79c0358b42088fe62b783d8885753
X-GitHub-Login: Bert-Proesmans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Explicitly convert the port option (number type) to a string into the caddyfile.
---
 nixos/modules/services/web-servers/caddy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
index 8d60ab71771e..2ff45efd4e43 100644
--- a/nixos/modules/services/web-servers/caddy/default.nix
+++ b/nixos/modules/services/web-servers/caddy/default.nix
@@ -435,13 +435,13 @@ in
           null
           options.services.caddy.httpPort.default
         ]
-      ) "http_port ${cfg.httpPort}"}
+      ) "http_port ${toString cfg.httpPort}"}
       ${optionalString (
         !elem cfg.httpsPort [
           null
           options.services.caddy.httpsPort.default
         ]
-      ) "https_port ${cfg.httpsPort}"}
+      ) "https_port ${toString cfg.httpsPort}"}
       log {
         ${cfg.logFormat}
       }
