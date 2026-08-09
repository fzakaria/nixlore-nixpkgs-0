From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-unit: check a different attribute than allowUnfree
Date: Sun, 09 Aug 2026 23:49:14 +0000
Message-ID: <550948.patch.7557d72e5055@nixpkgs.nixlore.dev>
In-Reply-To: <550948@nixpkgs.nixlore.dev>
References: <550948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550948/commits/7557d72e50553aa134d53ac60d0a6e226833dca9
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/config-nix-unit.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/test/config-nix-unit.nix b/pkgs/test/config-nix-unit.nix
index cd16d5ca1c43..6d2dffc5714d 100644
--- a/pkgs/test/config-nix-unit.nix
+++ b/pkgs/test/config-nix-unit.nix
@@ -72,9 +72,9 @@ in
         config =
           { pkgs, lib, ... }:
           {
-            allowUnfree = lib.isAttrs pkgs;
+            checkMeta = lib.isAttrs pkgs;
           };
-      }).config.allowUnfree;
+      }).config.checkMeta;
     expected = true;
   };
 
