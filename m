From: "prescientmoon" <git@moonythm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] nixos-vars: fix invalid usage of `writeShellScript` in examples
Date: Wed, 29 Jul 2026 18:52:34 +0000
Message-ID: <547171.patch.7c23ff0987df@nixpkgs.nixlore.dev>
In-Reply-To: <547171@nixpkgs.nixlore.dev>
References: <547171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547171/commits/7c23ff0987df3bcda31cbedff17d7ab48612cda9
X-GitHub-Login: prescientmoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/security/vars.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/security/vars.nix b/nixos/modules/security/vars.nix
index 8b098d59dcf4..50d99aa92ca2 100644
--- a/nixos/modules/security/vars.nix
+++ b/nixos/modules/security/vars.nix
@@ -8,7 +8,7 @@ let
     lib.mkOption {
       inherit description;
       type = lib.types.functionTo lib.types.pathInStore;
-      example = pkgs: pkgs.writeShellScript "echo 'Hi!'";
+      example = pkgs: pkgs.writeShellScript "example" "echo 'Hi!'";
     };
 
   nullableDeferredPackage =
@@ -16,7 +16,7 @@ let
     lib.mkOption {
       inherit description;
       type = lib.types.nullOr (lib.types.functionTo lib.types.pathInStore);
-      example = pkgs: pkgs.writeShellScript "echo 'Hi!'";
+      example = pkgs: pkgs.writeShellScript "example" "echo 'Hi!'";
       default = null;
     };
 
