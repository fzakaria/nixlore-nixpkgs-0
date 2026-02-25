From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/wyoming-piper: zeroconf improvements
Date: Wed, 25 Feb 2026 02:23:12 +0000
Message-ID: <493887.patch.4e807c814a03@nixpkgs.nixlore.dev>
In-Reply-To: <493887@nixpkgs.nixlore.dev>
References: <493887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493887/commits/4e807c814a0328a1a7f5ec61f2fae35808676b6c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/home-automation/wyoming/piper.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/home-automation/wyoming/piper.nix b/nixos/modules/services/home-automation/wyoming/piper.nix
index 2252772d9f68..e4c1971830f3 100644
--- a/nixos/modules/services/home-automation/wyoming/piper.nix
+++ b/nixos/modules/services/home-automation/wyoming/piper.nix
@@ -37,7 +37,7 @@ in
       '';
       type = types.attrsOf (
         types.submodule (
-          { ... }:
+          { name, ... }:
           {
             options = {
               enable = mkEnableOption "Wyoming Piper server";
@@ -49,7 +49,7 @@ in
 
                 name = mkOption {
                   type = str;
-                  default = "piper";
+                  default = "piper-${name}";
                   description = ''
                     The advertised name for zeroconf discovery.
                   '';
@@ -205,8 +205,11 @@ in
             RestrictAddressFamilies = [
               "AF_INET"
               "AF_INET6"
-              "AF_NETLINK"
               "AF_UNIX"
+            ]
+            ++ lib.optionals options.zeroconf.enable [
+              # Zeroconf support require network interface enumeration
+              "AF_NETLINK"
             ];
             RestrictNamespaces = true;
             RestrictRealtime = true;
