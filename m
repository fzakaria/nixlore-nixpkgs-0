From: "Tim van Herpen" <tim@timvherpen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/lubelogger: add listenAddress option
Date: Wed, 17 Jun 2026 09:49:00 +0000
Message-ID: <532599.patch.b081c557b4c9@nixpkgs.nixlore.dev>
In-Reply-To: <532599@nixpkgs.nixlore.dev>
References: <532599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532599/commits/b081c557b4c92e1ca4e1fc269ce5585619ad3aad
X-GitHub-Login: TimvHerpen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/lubelogger.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/lubelogger.nix b/nixos/modules/services/web-apps/lubelogger.nix
index 7bb7bad2cd98..12b4b68ef637 100644
--- a/nixos/modules/services/web-apps/lubelogger.nix
+++ b/nixos/modules/services/web-apps/lubelogger.nix
@@ -32,6 +32,12 @@ in
         type = lib.types.port;
       };
 
+      listenAddress = lib.mkOption {
+        description = "The address LubeLogger will listen on.";
+        default = "localhost";
+        type = lib.types.str;
+      };
+
       user = lib.mkOption {
         description = "User account under which LubeLogger runs.";
         default = "lubelogger";
@@ -91,7 +97,7 @@ in
       wantedBy = [ "multi-user.target" ];
 
       environment = {
-        Kestrel__Endpoints__Http__Url = "http://localhost:${toString cfg.port}";
+        Kestrel__Endpoints__Http__Url = "http://${cfg.listenAddress}:${toString cfg.port}";
       }
       // cfg.settings;
 
