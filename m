From: "6543" <6543@obermui.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] services.connman: remove with usage
Date: Sun, 07 Sep 2025 13:08:25 +0000
Message-ID: <440928.patch.e0af9ab6b00e@nixpkgs.nixlore.dev>
In-Reply-To: <440928@nixpkgs.nixlore.dev>
References: <440928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440928/commits/e0af9ab6b00e0a47216adcccd5577edb0522fdb2
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/connman.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/networking/connman.nix b/nixos/modules/services/networking/connman.nix
index a59a494f6337..d3a8e236358e 100644
--- a/nixos/modules/services/networking/connman.nix
+++ b/nixos/modules/services/networking/connman.nix
@@ -16,7 +16,7 @@ let
   enableIwd = cfg.wifi.backend == "iwd";
 in
 {
-  meta.maintainers = with lib.maintainers; [ ];
+  meta.maintainers = [ ];
 
   imports = [
     (lib.mkRenamedOptionModule [ "networking" "connman" ] [ "services" "connman" ])
@@ -59,7 +59,7 @@ in
       };
 
       networkInterfaceBlacklist = lib.mkOption {
-        type = with lib.types; listOf str;
+        type = lib.types.listOf lib.types.str;
         default = [
           "vmnet"
           "vboxnet"
@@ -87,7 +87,7 @@ in
       };
 
       extraFlags = lib.mkOption {
-        type = with lib.types; listOf str;
+        type = lib.types.listOf lib.types.str;
         default = [ ];
         example = [ "--nodnsproxy" ];
         description = ''
