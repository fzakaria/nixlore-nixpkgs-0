From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/users-groups: group members filter by enabled
Date: Fri, 18 Jul 2025 21:16:33 +0000
Message-ID: <426495.patch.6cdee65115c4@nixpkgs.nixlore.dev>
In-Reply-To: <426495@nixpkgs.nixlore.dev>
References: <426495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426495/commits/6cdee65115c4d89626645088b69b82afba7774be
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/users-groups.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
index 636ff2655a65..6d534ed237f6 100644
--- a/nixos/modules/config/users-groups.nix
+++ b/nixos/modules/config/users-groups.nix
@@ -535,7 +535,7 @@ let
         name = mkDefault name;
 
         members = mapAttrsToList (n: u: u.name) (
-          filterAttrs (n: u: elem config.name u.extraGroups) cfg.users
+          filterAttrs (n: u: u.enable && elem config.name u.extraGroups) cfg.users
         );
       };
 
