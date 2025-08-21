From: "Brendan Taylor" <bct@diffeq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/borgmatic: do not use pg_dumpall when a format is set (#413251)
Date: Thu, 21 Aug 2025 15:24:39 +0000
Message-ID: <435593.patch.55ce6a8344be@nixpkgs.nixlore.dev>
In-Reply-To: <435593@nixpkgs.nixlore.dev>
References: <435593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435593/commits/55ce6a8344befbee9c4b36df2d3c565a07f223d4
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d0be8ff24246bb5101b4c1f5cf451f99bf2650de)
---
 nixos/modules/services/backup/borgmatic.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/borgmatic.nix b/nixos/modules/services/backup/borgmatic.nix
index f2f35f97d0dd..c6e0a1db048c 100644
--- a/nixos/modules/services/backup/borgmatic.nix
+++ b/nixos/modules/services/backup/borgmatic.nix
@@ -25,7 +25,7 @@ let
         in
         {
           pg_dump_command =
-            if d.name == "all" then
+            if d.name == "all" && (!(d ? format) || isNull d.format) then
               "${as_user}${postgresql}/bin/pg_dumpall"
             else
               "${as_user}${postgresql}/bin/pg_dump";
