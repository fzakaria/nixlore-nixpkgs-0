From: "Lucas Fernando Cardoso Nunes" <lucasfc.nunes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dnscrypt-proxy: refactor settings type
Date: Mon, 03 Aug 2026 15:43:05 +0000
Message-ID: <548856.patch.0d5649a5c4c5@nixpkgs.nixlore.dev>
In-Reply-To: <548856@nixpkgs.nixlore.dev>
References: <548856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548856/commits/0d5649a5c4c508aad406005ce6c7daba6513dc9a
X-GitHub-Login: lucasfcnunes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/dnscrypt-proxy.nix    |  3 ++-
 nixos/tests/dnscrypt-proxy.nix                | 21 ++++++++++++++++---
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/dnscrypt-proxy.nix b/nixos/modules/services/networking/dnscrypt-proxy.nix
index 5f9acc6d025c..202eac103a9b 100644
--- a/nixos/modules/services/networking/dnscrypt-proxy.nix
+++ b/nixos/modules/services/networking/dnscrypt-proxy.nix
@@ -8,6 +8,7 @@
 let
 
   cfg = config.services.dnscrypt-proxy;
+  settingsFormat = pkgs.formats.toml { };
 
 in
 
@@ -36,7 +37,7 @@ in
           };
         }
       '';
-      type = lib.types.attrs;
+      type = settingsFormat.type;
       default = { };
     };
 
diff --git a/nixos/tests/dnscrypt-proxy.nix b/nixos/tests/dnscrypt-proxy.nix
index 72a65f449670..683641196d6b 100644
--- a/nixos/tests/dnscrypt-proxy.nix
+++ b/nixos/tests/dnscrypt-proxy.nix
@@ -1,6 +1,7 @@
 { lib, ... }:
 let
   localProxyPort = 43;
+  localProxyExtraPort = 44;
 in
 {
   name = "dnscrypt-proxy";
@@ -12,11 +13,21 @@ in
     client =
       { ... }:
       {
-        security.apparmor.enable = true;
+        imports = [
+          # Tests if dnscrypt-proxy settings correctly deep-merge across modules,
+          # and that the resulting config works.
+          # See https://github.com/NixOS/nixpkgs/issues/523152
+          {
+            services.dnscrypt-proxy.settings.listen_addresses = [ "127.0.0.1:${toString localProxyPort}" ];
+          }
+          {
+            services.dnscrypt-proxy.settings.listen_addresses = [ "127.0.0.1:${toString localProxyExtraPort}" ];
+          }
+        ];
 
+        security.apparmor.enable = true;
         services.dnscrypt-proxy.enable = true;
         services.dnscrypt-proxy.settings = {
-          listen_addresses = [ "127.0.0.1:${toString localProxyPort}" ];
           sources.public-resolvers = {
             urls = [ "https://download.dnscrypt.info/resolvers-list/v2/public-resolvers.md" ];
             cache_file = "public-resolvers.md";
@@ -26,7 +37,10 @@ in
         };
 
         services.dnsmasq.enable = true;
-        services.dnsmasq.settings.server = [ "127.0.0.1#${toString localProxyPort}" ];
+        services.dnsmasq.settings.server = [
+          "127.0.0.1#${toString localProxyPort}"
+          "127.0.0.1#${toString localProxyExtraPort}"
+        ];
       };
   };
 
@@ -34,5 +48,6 @@ in
     client.wait_for_unit("dnsmasq")
     client.wait_for_unit("dnscrypt-proxy")
     client.wait_until_succeeds("ss --numeric --udp --listening | grep -q ${toString localProxyPort}")
+    client.wait_until_succeeds("ss --numeric --udp --listening | grep -q ${toString localProxyExtraPort}")
   '';
 }
