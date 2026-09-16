From: "novalkun" <novalkun@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nordvpn: inherit maintainers from package
Date: Wed, 16 Sep 2026 14:01:48 +0000
Message-ID: <563907.patch.20ee50400c0d@nixpkgs.nixlore.dev>
In-Reply-To: <563907@nixpkgs.nixlore.dev>
References: <563907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563907/commits/20ee50400c0d22abf278197b8586b1b2aa76cab5
X-GitHub-Login: novalkun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/nordvpn.nix | 4 +---
 nixos/tests/nordvpn.nix                       | 4 ++--
 2 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/networking/nordvpn.nix b/nixos/modules/services/networking/nordvpn.nix
index 74fad7282532..02c3379c89c1 100644
--- a/nixos/modules/services/networking/nordvpn.nix
+++ b/nixos/modules/services/networking/nordvpn.nix
@@ -166,8 +166,6 @@ in
 
   meta = {
     doc = ./nordvpn.md;
-    maintainers = with lib.maintainers; [
-      novalkun
-    ];
+    maintainers = pkgs.nordvpn.meta.maintainers;
   };
 }
diff --git a/nixos/tests/nordvpn.nix b/nixos/tests/nordvpn.nix
index c6e96b7b61ff..399860472a87 100644
--- a/nixos/tests/nordvpn.nix
+++ b/nixos/tests/nordvpn.nix
@@ -1,7 +1,7 @@
-{ lib, ... }:
+{ lib, pkgs, ... }:
 {
   name = "nordvpn";
-  meta.maintainers = [ ];
+  meta.maintainers = pkgs.nordvpn.meta.maintainers;
   nodes =
     let
       commonConfig = user: {
