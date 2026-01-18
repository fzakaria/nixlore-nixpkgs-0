From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/unbound: add special case for view settings
Date: Sun, 18 Jan 2026 13:20:54 +0000
Message-ID: <481307.patch.563cbe473cbe@nixpkgs.nixlore.dev>
In-Reply-To: <481307@nixpkgs.nixlore.dev>
References: <481307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481307/commits/563cbe473cbe2a69c79a8d54b68917ec89010902
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unbound demands that `view:` blocks start with a `name:` property. As
the order of the attrset is user defined, add a special case for
`settings.view`;

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 nixos/modules/services/networking/unbound.nix | 29 ++++++++++++++++---
 nixos/tests/unbound.nix                       | 28 ++++++++++++++++++
 2 files changed, 53 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
index af8664fd3137..cd4985cbaa47 100644
--- a/nixos/modules/services/networking/unbound.nix
+++ b/nixos/modules/services/networking/unbound.nix
@@ -30,12 +30,32 @@ let
     else
       throw (traceSeq v "services.unbound.settings: unexpected type");
 
-  confNoServer = concatStringsSep "\n" (
-    (mapAttrsToList (toConf "") (removeAttrs cfg.settings [ "server" ])) ++ [ "" ]
+  # Most settings can be mapped using toConf. Some require special handling
+  confBase = concatLines (
+    (mapAttrsToList (toConf "") (
+      removeAttrs cfg.settings [
+        "server"
+        "view"
+      ]
+    ))
+    ++ [ "" ]
   );
-  confServer = concatStringsSep "\n" (
+  confServer = concatLines (
     mapAttrsToList (toConf "  ") (removeAttrs cfg.settings.server [ "define-tag" ])
   );
+  # View entries have to start with the name property
+  confViews = concatLines (
+    flatten (
+      map (
+        view:
+        [
+          "view:"
+          "  name: ${view.name}"
+        ]
+        ++ mapAttrsToList (toConf "  ") (removeAttrs view [ "name" ])
+      ) cfg.settings.view or [ ]
+    )
+  );
 
   confFileUnchecked = pkgs.writeText "unbound.conf" ''
     server:
@@ -43,7 +63,8 @@ let
       toOption "  " "define-tag" cfg.settings.server.define-tag
     )}
     ${confServer}
-    ${confNoServer}
+    ${confBase}
+    ${confViews}
   '';
   confFile =
     if cfg.checkconf then
diff --git a/nixos/tests/unbound.nix b/nixos/tests/unbound.nix
index 1e656fc5fcf2..f6e46b500d04 100644
--- a/nixos/tests/unbound.nix
+++ b/nixos/tests/unbound.nix
@@ -90,11 +90,27 @@ in
                 "::1 allow"
                 "127.0.0.0/8 allow"
               ];
+              access-control-view = [
+                "192.168.0.0/24 block-restricted"
+                "fd21::/64 block-restricted"
+              ];
               local-data = [
                 ''"example.local. IN A 1.2.3.4"''
                 ''"example.local. IN AAAA abcd::eeff"''
+                ''"restricted.example.local. IN A 1.3.3.7"''
+                ''"restricted.example.local. IN AAAA abcd::1337"''
               ];
             };
+            view = [
+              {
+                name = "block-restricted";
+                local-data = [
+                  ''"restricted.example.local. IN A 127.0.0.1"''
+                  ''"restricted.example.local. IN AAAA ::1"''
+                ];
+                view-first = true;
+              }
+            ];
           };
         };
       };
@@ -281,6 +297,9 @@ in
 
       zone = "example.local."
       records = [("AAAA", "abcd::eeff"), ("A", "1.2.3.4")]
+      zone_restricted = "restricted.example.local."
+      records_restricted = [("AAAA", "abcd::1337"), ("A", "1.3.3.7")]
+      records_restricted_blocked = [("AAAA", "::1"), ("A", "127.0.0.1")]
 
 
       def query(
@@ -340,6 +359,10 @@ in
       with subtest("test the authoritative servers local responses"):
           test(authoritative, ["::1", "127.0.0.1"])
 
+      # verify that we can resolve restricted zone locally
+      with subtest("test the authoritative servers local responses for restricted zone"):
+          test(authoritative, ["::1", "127.0.0.1"], zone=zone_restricted, records=records_restricted)
+
       resolver.wait_for_unit("unbound.service")
 
       with subtest("root is unable to use unbounc-control when the socket is not configured"):
@@ -350,6 +373,11 @@ in
       with subtest("test that the resolver resolves on all protocols and transports"):
           test(resolver, ["::1", "127.0.0.1"], doh=True)
 
+      # verify that the resolver is NOT able to resolve restricted zone locally
+      with subtest("test the authoritative servers blocks responses for restricted zone"):
+          test(resolver, ["::1", "127.0.0.1"], zone=zone_restricted, records=records_restricted_blocked)
+
+
       resolver.wait_for_unit("multi-user.target")
 
       with subtest("client should be able to query the resolver"):
