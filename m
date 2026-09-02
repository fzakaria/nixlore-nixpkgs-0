From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sing-box: 1.13.21 -> 1.14.0
Date: Wed, 02 Sep 2026 06:31:28 +0000
Message-ID: <558400.c5505479787@nixpkgs.nixlore.dev>
In-Reply-To: <558400@nixpkgs.nixlore.dev>
References: <558400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558400#issuecomment-5505479787
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sing-box reworked DNS in 1.14.0, which means it no longer reads `/etc/hosts` by default: https://github.com/SagerNet/sing-box/commit/28b25598ed56864196aa5b666f3149b256e5c220

https://sing-box.sagernet.org/configuration/dns/server/hosts/#predefined

`nixosTests.sing-box` relies on the hosts file to distinguish `target_host` and `server_host`, so we need to adjust the test.

```
diff --git a/nixos/tests/sing-box.nix b/nixos/tests/sing-box.nix
index 820675d69a11..13944ab5c696 100644
--- a/nixos/tests/sing-box.nix
+++ b/nixos/tests/sing-box.nix
@@ -14,6 +14,11 @@ let
     value = lib.singleton k;
   }) hosts;
 
+  hostsDns = {
+    type = "hosts";
+    tag = "dns:hosts";
+  };
+
   vmessPort = 1080;
   vmessUUID = "bf000d23-0752-40b4-affe-68f7707a9661";
   vmessInbound = {
@@ -255,6 +260,10 @@ in
         services.sing-box = {
           enable = true;
           settings = {
+            dns = {
+              final = hostsDns.tag;
+              servers = [ hostsDns ];
+            };
             inbounds = [
               tunInbound
             ];
@@ -270,6 +279,7 @@ in
               vmessOutbound
             ];
             route = {
+              default_domain_resolver = hostsDns.tag;
               default_interface = "eth1";
               final = "outbound:block";
               rules = [
@@ -314,6 +324,10 @@ in
         services.sing-box = {
           enable = true;
           settings = {
+            dns = {
+              final = hostsDns.tag;
+              servers = [ hostsDns ];
+            };
             inbounds = [
               tunInbound
             ];
@@ -341,6 +355,7 @@ in
               }
             ];
             route = {
+              default_domain_resolver = hostsDns.tag;
               default_interface = "eth1";
               final = "outbound:block";
               rules = [
@@ -386,6 +401,10 @@ in
         services.sing-box = {
           enable = true;
           settings = {
+            dns = {
+              final = hostsDns.tag;
+              servers = [ hostsDns ];
+            };
             inbounds = [
               {
                 tag = "inbound:tproxy";
@@ -407,6 +426,7 @@ in
               vmessOutbound
             ];
             route = {
+              default_domain_resolver = hostsDns.tag;
               default_interface = "eth1";
               final = "outbound:block";
               rules = [
```
