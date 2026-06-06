From: "Jack Rosenberg" <mail@jackr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] {nixos/tests/shadowsocks, nixos/shadowsocks}: swap to shadowsocks-rust
Date: Sat, 06 Jun 2026 15:05:32 +0000
Message-ID: <528827.patch.7aa5d7479076@nixpkgs.nixlore.dev>
In-Reply-To: <528827@nixpkgs.nixlore.dev>
References: <528827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528827/commits/7aa5d747907657d1cf9ac6d49ae611709e3c1fdb
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/shadowsocks.nix       | 20 +++++--------------
 nixos/tests/shadowsocks/common.nix            |  2 +-
 nixos/tests/shadowsocks/default.nix           | 12 -----------
 3 files changed, 6 insertions(+), 28 deletions(-)

diff --git a/nixos/modules/services/networking/shadowsocks.nix b/nixos/modules/services/networking/shadowsocks.nix
index 79a0b66d260c..56848dfde185 100644
--- a/nixos/modules/services/networking/shadowsocks.nix
+++ b/nixos/modules/services/networking/shadowsocks.nix
@@ -29,14 +29,6 @@ let
 
   configFile = pkgs.writeText "shadowsocks.json" (builtins.toJSON opts);
 
-  executablesMap = {
-    "${getName pkgs.shadowsocks-libev}" = {
-      server = "ss-server";
-    };
-    "${getName pkgs.shadowsocks-rust}" = {
-      server = "ssserver";
-    };
-  };
 in
 {
 
@@ -50,12 +42,12 @@ in
         type = types.bool;
         default = false;
         description = ''
-          Whether to run shadowsocks-libev shadowsocks server.
+          Whether to run shadowsocks-rust shadowsocks server.
         '';
       };
 
       package = mkPackageOption pkgs "Shadowsocks" {
-        default = "shadowsocks-libev";
+        default = "shadowsocks-rust";
       };
 
       localAddress = mkOption {
@@ -157,8 +149,8 @@ in
           provided options. The provided attrset will be serialized to JSON and
           has to contain valid shadowsocks options. Unfortunately most
           additional options are undocumented but it's easy to find out what is
-          available by looking into the source code of
-          <https://github.com/shadowsocks/shadowsocks-libev/blob/master/src/jconf.c>
+          available by looking at the wiki
+          <https://github.com/shadowsocks/shadowsocks/wiki>
         '';
       };
     };
@@ -171,8 +163,6 @@ in
     assertions = [
       {
         # xor, make sure either password or passwordFile be set.
-        # shadowsocks-libev not support plain/none encryption method
-        # which indicated that password must set.
         assertion =
           let
             noPasswd = cfg.password == null;
@@ -202,7 +192,7 @@ in
         ${optionalString (cfg.passwordFile != null) ''
           cat ${configFile} | jq --arg password "$(cat "${cfg.passwordFile}")" '. + { password: $password }' > /tmp/shadowsocks.json
         ''}
-        exec ${(executablesMap.${getName cfg.package}).server} -c ${
+        exec ${lib.getExe' cfg.package "ssserver"} -c ${
           if cfg.passwordFile != null then "/tmp/shadowsocks.json" else configFile
         }
       '';
diff --git a/nixos/tests/shadowsocks/common.nix b/nixos/tests/shadowsocks/common.nix
index 1ce54101a8be..086391c29200 100644
--- a/nixos/tests/shadowsocks/common.nix
+++ b/nixos/tests/shadowsocks/common.nix
@@ -61,7 +61,7 @@ import ../make-test-python.nix (
           description = "connect to shadowsocks";
           after = [ "network.target" ];
           wantedBy = [ "multi-user.target" ];
-          path = with pkgs; [ shadowsocks-libev ];
+          path = with pkgs; [ shadowsocks-rust ];
           script = ''
             exec ss-local \
                 -s 192.168.0.1 \
diff --git a/nixos/tests/shadowsocks/default.nix b/nixos/tests/shadowsocks/default.nix
index 62e67d59afd6..cb30c3b50c90 100644
--- a/nixos/tests/shadowsocks/default.nix
+++ b/nixos/tests/shadowsocks/default.nix
@@ -5,23 +5,11 @@
 }:
 
 {
-  "basic-libev" = import ./common.nix {
-    name = "basic-libev";
-    package = pkgs.shadowsocks-libev;
-  };
-
   "basic-rust" = import ./common.nix {
     name = "basic-rust";
     package = pkgs.shadowsocks-rust;
   };
 
-  "v2ray-plugin-libev" = import ./common.nix {
-    name = "v2ray-plugin-libev";
-    package = pkgs.shadowsocks-libev;
-    plugin = "${pkgs.shadowsocks-v2ray-plugin}/bin/v2ray-plugin";
-    pluginOpts = "host=nixos.org";
-  };
-
   "v2ray-plugin-rust" = import ./common.nix {
     name = "v2ray-plugin-rust";
     package = pkgs.shadowsocks-rust;
