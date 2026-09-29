From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos/nordvpn: narrow nordvpnd.socket permissions
Date: Tue, 29 Sep 2026 14:42:22 +0000
Message-ID: <568291.patch.6714cc5c346e@nixpkgs.nixlore.dev>
In-Reply-To: <568291@nixpkgs.nixlore.dev>
References: <568291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568291/commits/6714cc5c346e71408b20161d803bbc4ddfd0fb64
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UNIX stream sockets do not need execute bits. Use 0660 instead of 0770
to retain read/write access for the owner and group. Both modes already
deny access to other users.

Co-authored-by: different-error <tundra.louse2584@eagereverest.com>
Assisted-by: Claude Code (Sonnet 5, claude-sonnet-5)
Assisted-by: OpenCode (GPT-6.1 Sol, openai/gpt-6.1-sol)
---
 nixos/modules/services/networking/nordvpn.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
index 13ddb51452ea..ac97f65a0c9c 100644
--- a/nixos/modules/services/networking/nordvpn.nix
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -148,7 +148,7 @@ in
         DirectoryMode = "0750";
         NoDelay = true;
         SocketGroup = cfg.group;
-        SocketMode = "0770";
+        SocketMode = "0660";
         SocketUser = cfg.user;
       };
       wantedBy = [ "sockets.target" ];
