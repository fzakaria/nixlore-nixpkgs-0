From: "Johannes Kirschbauer" <hsjobeki@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pkgs/config: remove types.uniq from mkMassRebuild
Date: Mon, 10 Aug 2026 18:35:47 +0000
Message-ID: <551224.patch.301e1dd8e7a8@nixpkgs.nixlore.dev>
In-Reply-To: <551224@nixpkgs.nixlore.dev>
References: <551224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551224/commits/301e1dd8e7a8db8c73a2f5ef928483f7ba2c6055
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the current state wrapping with types.uniq is a no-op.
The pre-merge behavior in 'nixpkgs.nix' unifies definitions into a single one
so 'uniq' never fires.
Enforcing uniq on a bool is also overly restrictive.

This commit relaxes this constraint. So once we enable normal module merging it doesn't cause regressions
---
 pkgs/top-level/config.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
index 058e383e0b7a..e900b41da631 100644
--- a/pkgs/top-level/config.nix
+++ b/pkgs/top-level/config.nix
@@ -22,7 +22,7 @@ let
     mkOption (
       removeAttrs args [ "feature" ]
       // {
-        type = args.type or (types.uniq types.bool);
+        type = args.type or types.bool;
         default = args.default or false;
         description = (
           (args.description or ''
