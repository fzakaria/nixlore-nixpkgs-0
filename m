From: "Tom Oostveen" <tomoostveen.06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nixosTests.xandikos: update to reflect module refactorings
Date: Tue, 14 Jul 2026 22:03:26 +0000
Message-ID: <541968.patch.056494b2651e@nixpkgs.nixlore.dev>
In-Reply-To: <541968@nixpkgs.nixlore.dev>
References: <541968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541968/commits/056494b2651e0703a072a1bffea044aad313a15e
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/xandikos.nix | 23 ++++++++---------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/nixos/tests/xandikos.nix b/nixos/tests/xandikos.nix
index 5952009c1e00..6807ba6c32d6 100644
--- a/nixos/tests/xandikos.nix
+++ b/nixos/tests/xandikos.nix
@@ -16,23 +16,16 @@
         80
         8080
       ];
-      services.xandikos.enable = true;
-      services.xandikos.address = "localhost";
-      services.xandikos.port = 8080;
-      services.xandikos.routePrefix = "/xandikos-prefix/";
-      services.xandikos.extraOptions = [
-        "--defaults"
-      ];
-      services.nginx = {
+      services.xandikos = {
         enable = true;
-        recommendedProxySettings = true;
-        virtualHosts."xandikos" = {
-          serverName = "xandikos.local";
-          basicAuth.xandikos = "snakeOilPassword";
-          locations."/xandikos/" = {
-            proxyPass = "http://localhost:8080/xandikos-prefix/";
-          };
+        settings = {
+          listen-address = "localhost";
+          port = 8080;
+          route-prefix = "/xandikos/";
+          defaults = true;
         };
+        domain = "xandikos.local";
+        nginx.basicAuth.xandikos = "snakeOilPassword";
       };
     };
   };
