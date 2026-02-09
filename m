From: "RockWolf" <git@rockwolf.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nm-file-secret-agent: enable `trim` by default
Date: Mon, 09 Feb 2026 20:58:00 +0000
Message-ID: <488850.patch.e273c1a788de@nixpkgs.nixlore.dev>
In-Reply-To: <488850@nixpkgs.nixlore.dev>
References: <488850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488850/commits/e273c1a788dedec40b5d5a3ff3b6fdd552aefd16
X-GitHub-Login: DerRockWolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a very sensible default.
Most users use editors that automatically add trailing newlines, and enabling `trim` by default saves them the effort of finding the root cause of invalid password errors themselves.
---
 nixos/modules/services/networking/nm-file-secret-agent.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/nm-file-secret-agent.nix b/nixos/modules/services/networking/nm-file-secret-agent.nix
index f1cac3dd279d..4e36605b242d 100644
--- a/nixos/modules/services/networking/nm-file-secret-agent.nix
+++ b/nixos/modules/services/networking/nm-file-secret-agent.nix
@@ -112,7 +112,7 @@ in
               trim = lib.mkOption {
                 description = "whether leading and trailing whitespace should be stripped from the files content before being passed to NetworkManager";
                 type = lib.types.nullOr lib.types.bool;
-                default = null;
+                default = true;
               };
             };
           }
