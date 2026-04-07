From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/31] nixos/nsswitch: use 'or false' for services.nscd.enable read
Date: Tue, 07 Apr 2026 18:20:00 +0000
Message-ID: <507676.patch.ebbe701dff8d@nixpkgs.nixlore.dev>
In-Reply-To: <507676@nixpkgs.nixlore.dev>
References: <507676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507676/commits/ebbe701dff8d344be39acdb7d93322f095096dec
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

config.services.nscd.enable is defined in services/system/nscd.nix.
Guard the read in the assertion so nsswitch.nix works without
nscd.nix loaded.
---
 nixos/modules/config/nsswitch.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/config/nsswitch.nix b/nixos/modules/config/nsswitch.nix
index 797d2422e27c..5b9679d441eb 100644
--- a/nixos/modules/config/nsswitch.nix
+++ b/nixos/modules/config/nsswitch.nix
@@ -131,7 +131,7 @@
   config = {
     assertions = [
       {
-        assertion = config.system.nssModules.path != "" -> config.services.nscd.enable;
+        assertion = config.system.nssModules.path != "" -> (config.services.nscd.enable or false);
         message = ''
           Loading NSS modules from system.nssModules (${config.system.nssModules.path}),
           requires services.nscd.enable being set to true.
