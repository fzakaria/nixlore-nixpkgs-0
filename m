From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/anki-sync-server: Use hashed passwords for user accounts
Date: Tue, 12 May 2026 01:24:23 +0000
Message-ID: <519214.patch.8203a6274885@nixpkgs.nixlore.dev>
In-Reply-To: <519214@nixpkgs.nixlore.dev>
References: <519214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519214/commits/8203a6274885192b14ad962d598047c49ad96192
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passwords for user accounts are stored in cleartext at the moment.
Probably because the anki-sync-server didn't support hashed passwords
since always. However, it got support for hashed passwords by now and
so there's no reason to store them in cleartext on the server side
anymore.

Thus, enable hashed passwords for NixOS versions starting from 26.11 by
default. For more information on this, please look at the official
documentation [1].

[1] https://docs.ankiweb.net/sync-server.html#hashed-passwords

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/misc/anki-sync-server.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/anki-sync-server.nix b/nixos/modules/services/misc/anki-sync-server.nix
index f5e7d10bd7c9..8defd5f82e70 100644
--- a/nixos/modules/services/misc/anki-sync-server.nix
+++ b/nixos/modules/services/misc/anki-sync-server.nix
@@ -122,6 +122,7 @@ in
         SYNC_BASE = cfg.baseDirectory;
         SYNC_HOST = specEscape cfg.address;
         SYNC_PORT = toString cfg.port;
+        PASSWORDS_HASHED = lib.mkIf (lib.versionAtLeast config.system.stateVersion "26.11") "1";
       };
 
       serviceConfig = {
