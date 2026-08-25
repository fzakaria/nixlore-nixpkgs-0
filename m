From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pdns-recursor: add api.enable to start the built-in webserver
Date: Tue, 25 Aug 2026 05:30:58 +0000
Message-ID: <556253.c5405983113@nixpkgs.nixlore.dev>
In-Reply-To: <556253@nixpkgs.nixlore.dev>
References: <556253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556253#issuecomment-5405983113
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good. If you want, add a subtest for the API:

```patch
diff --git a/nixos/tests/pdns-recursor.nix b/nixos/tests/pdns-recursor.nix
index 160d9a0fd2a0..ea5d075fee80 100644
--- a/nixos/tests/pdns-recursor.nix
+++ b/nixos/tests/pdns-recursor.nix
@@ -6,7 +6,9 @@
 
   nodes.server = {
     services.pdns-recursor.enable = true;
+    services.pdns-recursor.api.enable = true;
     services.pdns-recursor.exportHosts = true;
+    services.pdns-recursor.settings.webservice.api_key = "supersecret";
     networking.hosts."192.0.2.1" = [ "example.com" ];
   };
 
@@ -17,5 +19,10 @@
 
     with subtest("can resolve names"):
       assert "192.0.2.1" in server.succeed("host example.com localhost")
+
+    with subtest("api is working"):
+      server.wait_for_open_port(8082)
+      server.succeed("curl -f -H 'X-API-Key: supersecret' http://localhost:8082/api/v1/servers")
+      server.fail("curl -f http://localhost:8082/api/v1/servers")
   '';
 }
```
