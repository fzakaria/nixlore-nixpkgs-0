From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/mautrix-discord: update default config to match v0.7.5
Date: Sat, 19 Jul 2025 17:57:57 +0000
Message-ID: <426721.patch.2202440461b5@nixpkgs.nixlore.dev>
In-Reply-To: <426721@nixpkgs.nixlore.dev>
References: <426721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426721/commits/2202440461b5406ca6d541bf523f6da2ba98976e
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/mautrix/discord/compare/v0.7.4...v0.7.5#diff-8b9ef9c277ec2256b84aab2ff2c3b778753ac96389c892c95847057365b66016
---
 nixos/modules/services/matrix/mautrix-discord.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/matrix/mautrix-discord.nix b/nixos/modules/services/matrix/mautrix-discord.nix
index e4c5fa304223..d7bab1693a47 100644
--- a/nixos/modules/services/matrix/mautrix-discord.nix
+++ b/nixos/modules/services/matrix/mautrix-discord.nix
@@ -101,7 +101,7 @@ in
               type = lib.types.attrs;
               default = {
                 username_template = "discord_{{.}}";
-                displayname_template = "{{or .GlobalName .Username}}{{if .Bot}} (bot){{end}}";
+                displayname_template = "{{if .Webhook}}Webhook{{else}}{{or .GlobalName .Username}}{{if .Bot}} (bot){{end}}{{end}}";
                 channel_name_template = "{{if or (eq .Type 3) (eq .Type 4)}}{{.Name}}{{else}}#{{.Name}}{{end}}";
                 guild_name_template = "{{.Name}}";
                 private_chat_portal_meta = "default";
@@ -122,8 +122,8 @@ in
                 delete_portal_on_channel_delete = false;
                 delete_guild_on_leave = true;
                 federate_rooms = true;
-                prefix_webhook_messages = false;
-                enable_webhook_avatars = true;
+                prefix_webhook_messages = true;
+                enable_webhook_avatars = false;
                 use_discord_cdn_upload = true;
                 cache_media = "unencrypted";
                 direct_media = {
