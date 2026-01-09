From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/yggdrasil: ensure freeformType attrs are resolved
Date: Fri, 09 Jan 2026 18:27:31 +0000
Message-ID: <478484.patch.2e44c179920a@nixpkgs.nixlore.dev>
In-Reply-To: <478484@nixpkgs.nixlore.dev>
References: <478484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478484/commits/2e44c179920a7a0b975c7d3933f71e2a56bf6c2a
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib.types.attrs` is too lenient, allowing for invalid yggdrasil
configuration to make it's way into the final config. Since this
configuration ends up in a JSON file, changing the `freeformType` to
use the type definition from `pkgs.formats.json` allows for the
configuration to resolve correctly.
---
 nixos/modules/services/networking/yggdrasil.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
index 3f2f0277f59a..5d2dc2b8cd41 100644
--- a/nixos/modules/services/networking/yggdrasil.nix
+++ b/nixos/modules/services/networking/yggdrasil.nix
@@ -13,7 +13,6 @@ let
     bool
     listOf
     str
-    attrs
     submodule
     ;
   cfg = config.services.yggdrasil;
@@ -69,7 +68,7 @@ in
 
       settings = mkOption {
         type = submodule {
-          freeformType = attrs;
+          freeformType = (pkgs.formats.json { }).type;
           options = {
             PrivateKeyPath = mkOption {
               type = nullOr path;
