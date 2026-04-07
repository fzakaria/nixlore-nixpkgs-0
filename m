From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/31] nixos/stage-1: use 'or false' for boot.isContainer reads
Date: Tue, 07 Apr 2026 18:19:43 +0000
Message-ID: <507676.patch.a622baaed686@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676/commits/a622baaed686fc31dea01bc96bc1d4891d7a64d1
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

boot.isContainer is defined in virtualisation/nixos-containers.nix.
Guard reads so this module works without the containers module loaded.
---
 nixos/modules/system/boot/stage-1.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
index 08ab6bec05a1..9b409e8c1d86 100644
--- a/nixos/modules/system/boot/stage-1.nix
+++ b/nixos/modules/system/boot/stage-1.nix
@@ -487,8 +487,8 @@ in
 
     boot.initrd.enable = mkOption {
       type = types.bool;
-      default = !config.boot.isContainer;
-      defaultText = literalExpression "!config.boot.isContainer";
+      default = !(config.boot.isContainer or false);
+      defaultText = literalExpression "!(config.boot.isContainer or false)";
       description = ''
         Whether to enable the NixOS initial RAM disk (initrd). This may be
         needed to perform some initialisation tasks (like mounting
