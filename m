From: "Eman Resu" <78693624+quatquatt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/programs/fish: use `inherit` instead of `with`
Date: Sat, 22 Nov 2025 18:31:35 +0000
Message-ID: <464063.patch.38cf8aa5c58e@nixpkgs.nixlore.dev>
In-Reply-To: <464063@nixpkgs.nixlore.dev>
References: <464063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464063/commits/38cf8aa5c58e5d3211365aaa329e8cd831737f13
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/fish.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/fish.nix b/nixos/modules/programs/fish.nix
index 53f605dde95f..4e89b270970d 100644
--- a/nixos/modules/programs/fish.nix
+++ b/nixos/modules/programs/fish.nix
@@ -272,8 +272,8 @@ in
               package:
               pkgs.runCommandLocal
                 (
-                  with lib.strings;
                   let
+                    inherit (lib.strings) stringLength substring storeDir;
                     storeLength = stringLength storeDir + 34; # Nix' StorePath::HashLen + 2 for the separating slash and dash
                     pathName = substring storeLength (stringLength package - storeLength) package;
                   in
