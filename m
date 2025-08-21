From: "Brendan Taylor" <bct@diffeq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/borgmatic: do not use pg_dumpall when a format is set
Date: Thu, 21 Aug 2025 14:33:33 +0000
Message-ID: <435588.patch.86259861f0ca@nixpkgs.nixlore.dev>
In-Reply-To: <435588@nixpkgs.nixlore.dev>
References: <435588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435588/commits/86259861f0ca2677e22eef42e4d2c3bec99efc46
X-GitHub-Login: ntninja
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
