From: "Raj" <28287009+raj-magesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Create user even when it's not set to the default `webdav`
Date: Thu, 13 Nov 2025 22:22:32 +0000
Message-ID: <461385.patch.a111c10e43ea@nixpkgs.nixlore.dev>
In-Reply-To: <461385@nixpkgs.nixlore.dev>
References: <461385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461385/commits/a111c10e43eacc696e9e8c721512a39b3437b496
X-GitHub-Login: raj-magesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `services.webdav.user` is not set to `webdav`, the user account is not created, which causes errors when activating the service.
---
 .../services/network-filesystems/webdav.nix        | 14 +++++---------
 1 file changed, 5 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/webdav.nix b/nixos/modules/services/network-filesystems/webdav.nix
index 656f9c779e90..c71ba3697eed 100644
--- a/nixos/modules/services/network-filesystems/webdav.nix
+++ b/nixos/modules/services/network-filesystems/webdav.nix
@@ -80,17 +80,13 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    users.users = lib.mkIf (cfg.user == "webdav") {
-      webdav = {
-        description = "WebDAV daemon user";
-        group = cfg.group;
-        uid = config.ids.uids.webdav;
-      };
+    users.users."${cfg.user}" = {
+      description = "WebDAV daemon user";
+      group = cfg.group;
+      uid = config.ids.uids."${cfg.user}";
     };
 
-    users.groups = lib.mkIf (cfg.group == "webdav") {
-      webdav.gid = config.ids.gids.webdav;
-    };
+    users.groups."${cfg.group}".gid = config.ids.gids."${cfg.group}";
 
     systemd.services.webdav = {
       description = "WebDAV server";
