From: "Rvfg" <i@rvf6.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/mosquitto: use uid/gid instead of user/group
Date: Thu, 25 Dec 2025 15:41:31 +0000
Message-ID: <474136.patch.e649fa0cb54d@nixpkgs.nixlore.dev>
In-Reply-To: <474136@nixpkgs.nixlore.dev>
References: <474136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474136/commits/e649fa0cb54d15c0f7538c16f9b653d99ee48281
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When `system.etc.overlay.enable`, `user` and `group` options have no effect. Set uid/gid instead.
---
 nixos/modules/services/networking/mosquitto.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/mosquitto.nix b/nixos/modules/services/networking/mosquitto.nix
index 9ac643706d40..f2f59d89b8ad 100644
--- a/nixos/modules/services/networking/mosquitto.nix
+++ b/nixos/modules/services/networking/mosquitto.nix
@@ -773,8 +773,8 @@ in
       lib.imap0 (idx: listener: {
         name = "mosquitto/acl-${toString idx}.conf";
         value = {
-          user = config.users.users.mosquitto.name;
-          group = config.users.users.mosquitto.group;
+          uid = config.ids.uids.mosquitto;
+          gid = config.ids.gids.mosquitto;
           mode = "0400";
           text = (
             lib.concatStringsSep "\n" (
