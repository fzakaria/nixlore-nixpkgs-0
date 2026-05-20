From: "Noah Gitsham" <me@noahgitsham.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/anki-sync-server: Improve unset users assert message
Date: Wed, 20 May 2026 18:39:18 +0000
Message-ID: <522328.patch.cb1757b77803@nixpkgs.nixlore.dev>
In-Reply-To: <522328@nixpkgs.nixlore.dev>
References: <522328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522328/commits/cb1757b77803b3f650c7984a317e73fa5453a840
X-GitHub-Login: noahgitsham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since asserts do not tell you where they are coming from, this message
at first appeared to be some sort of issue with system user accounts.
---
 nixos/modules/services/misc/anki-sync-server.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/anki-sync-server.nix b/nixos/modules/services/misc/anki-sync-server.nix
index f5e7d10bd7c9..1c137e856007 100644
--- a/nixos/modules/services/misc/anki-sync-server.nix
+++ b/nixos/modules/services/misc/anki-sync-server.nix
@@ -108,7 +108,7 @@ in
     assertions = [
       {
         assertion = (builtins.length usersWithIndexesFile) + (builtins.length usersWithIndexesNoFile) > 0;
-        message = "At least one username-password pair must be set.";
+        message = "At least one username-password pair must be set in services.anki-sync-server.users.";
       }
     ];
     networking.firewall.allowedTCPPorts = mkIf cfg.openFirewall [ cfg.port ];
