From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.xandikos: make route consistent
Date: Wed, 18 Nov 2026 08:03:13 +0000
Message-ID: <589805.patch.2ed4459b577e@nixpkgs.nixlore.dev>
In-Reply-To: <589805@nixpkgs.nixlore.dev>
References: <589805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589805/commits/2ed4459b577ecb5bf10e3f92741412fc960e1c6d
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We declare `services.xandikos.routePrefix` as `/xandikos-prefix/`, but
expose the service as `/xandikos/` in nginx.

Xandikos builds all hrefs from routePrefix, so responses pointed at a
path the proxy doesn't serve, which fails on some clients like `plann`:

```
ERROR:caldav:Problems fetching calendar information: getting all
calendars - PropfindError at '405 Method Not Allowed
```

Instead, use `/xandikos/` for both, so the hrefs match the externally
visible path.
---
 nixos/tests/xandikos.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/tests/xandikos.nix b/nixos/tests/xandikos.nix
index 5952009c1e00..7c274864aeb9 100644
--- a/nixos/tests/xandikos.nix
+++ b/nixos/tests/xandikos.nix
@@ -19,7 +19,7 @@
       services.xandikos.enable = true;
       services.xandikos.address = "localhost";
       services.xandikos.port = 8080;
-      services.xandikos.routePrefix = "/xandikos-prefix/";
+      services.xandikos.routePrefix = "/xandikos/";
       services.xandikos.extraOptions = [
         "--defaults"
       ];
@@ -30,7 +30,7 @@
           serverName = "xandikos.local";
           basicAuth.xandikos = "snakeOilPassword";
           locations."/xandikos/" = {
-            proxyPass = "http://localhost:8080/xandikos-prefix/";
+            proxyPass = "http://localhost:8080/xandikos/";
           };
         };
       };
