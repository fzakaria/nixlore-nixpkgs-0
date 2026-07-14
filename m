From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] nixos/xandikos: properly set user for service
Date: Tue, 14 Jul 2026 22:03:24 +0000
Message-ID: <541968.patch.5130443bc440@nixpkgs.nixlore.dev>
In-Reply-To: <541968@nixpkgs.nixlore.dev>
References: <541968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541968/commits/5130443bc4408dd92a83fe1b791ce909ae7e82cb
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can't have both a DynamicUser and set a user and group. Also the
user and group haven't even been declared yet.
---
 nixos/modules/services/networking/xandikos.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/xandikos.nix b/nixos/modules/services/networking/xandikos.nix
index 55840c31057c..ad2b5a5f082b 100644
--- a/nixos/modules/services/networking/xandikos.nix
+++ b/nixos/modules/services/networking/xandikos.nix
@@ -138,6 +138,13 @@ in
   meta.maintainers = with lib.maintainers; [ _0x4A6F ];
 
   config = mkIf cfg.enable {
+    users.users.xandikos = {
+      isSystemUser = true;
+      group = "xandikos";
+    };
+
+    users.groups.xandikos = { };
+
     systemd.services.xandikos = {
       description = "A Simple Calendar and Contact Server";
       after = [ "network.target" ];
@@ -146,7 +153,6 @@ in
       serviceConfig = {
         User = "xandikos";
         Group = "xandikos";
-        DynamicUser = "yes";
         RuntimeDirectory = "xandikos";
         StateDirectory = "xandikos";
         StateDirectoryMode = "0700";
