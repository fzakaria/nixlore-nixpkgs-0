From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/tests/bcachefs: update meta.maintainers
Date: Sun, 14 Sep 2025 09:26:58 +0000
Message-ID: <442867.patch.3b41a66a6803@nixpkgs.nixlore.dev>
In-Reply-To: <442867@nixpkgs.nixlore.dev>
References: <442867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442867/commits/3b41a66a68033ab214fee18c75b8cb9283801bd9
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inherit maintainers from bcachefs-tools package.
---
 nixos/tests/bcachefs.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/bcachefs.nix b/nixos/tests/bcachefs.nix
index 868c6b347adb..24b5daf04534 100644
--- a/nixos/tests/bcachefs.nix
+++ b/nixos/tests/bcachefs.nix
@@ -1,7 +1,9 @@
 { pkgs, ... }:
 {
   name = "bcachefs";
-  meta.maintainers = with pkgs.lib.maintainers; [ Madouura ];
+  meta = {
+    inherit (pkgs.bcachefs-tools.meta) maintainers;
+  };
 
   nodes.machine =
     { pkgs, ... }:
