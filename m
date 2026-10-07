From: "Mirza Arnaut" <mirza.arnaut45@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/cloudflared: add ingressList option
Date: Wed, 07 Oct 2026 21:50:54 +0000
Message-ID: <571515.patch.114be4c8a81e@nixpkgs.nixlore.dev>
In-Reply-To: <571515@nixpkgs.nixlore.dev>
References: <571515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571515/commits/114be4c8a81efc7e25c76e73055a0da2a94ecaff
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cloudflared uses the first matching ingress rule, but `ingress` is an
attribute set keyed by hostname, so the order is fixed and there can
only be one rule per hostname. `ingressList` takes the rules as a list,
which keeps the order they are written in and allows several rules for
one hostname, e.g. with different paths.

Both options can be used together, rules from `ingressList` are
matched first.

Assisted-by: Claude Code (Claude Fable 5.1)
---
 .../manual/release-notes/rl-2611.section.md   |  2 +
 .../services/networking/cloudflared.nix       | 75 ++++++++++++++++++-
 nixos/tests/cloudflared.nix                   | 70 ++++++++++++++---
 3 files changed, 136 insertions(+), 11 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3c14c6745a47..18ca0956892f 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -698,6 +698,8 @@ The above example can be migrated via the following structured code block:
 
 - `services.fail2ban` now supports systemd socket activation via `fail2ban.socket`. The socket is owned by a system group `fail2ban` with mode `0660` (previously owned by the `root` group and had mode `0600`).
 
+- [`services.cloudflared.tunnels.<name>.ingressList`](#opt-services.cloudflared.tunnels._name_.ingressList) has been added, taking ingress rules as a list. Unlike `ingress`, this preserves the order of the rules and allows multiple rules for the same hostname, e.g. with different `path`s. Rules from `ingressList` are matched before those from `ingress`.
+
 - `services.prometheus.exporters.fail2ban` now runs as `DynamicUser` instead of the `fail2ban-exporter` user.
 
 - Enabling [`services.userborn`](#opt-services.userborn.enable) on a system that was previously managed by the default `update-users-groups.pl` script now imports the legacy state from `/var/lib/nixos/` on the first switch. Locked stub entries are added to `/etc/passwd` and `/etc/group` for every name recorded in `uid-map`/`gid-map` that no longer has a live entry, so a previously-used UID/GID cannot be reassigned to a different user. Subordinate id ranges recorded in `auto-subuid-map` are seeded into the subid files as well. If the import fails, userborn does not start and the user database is left untouched. Inspect `journalctl -u userborn-import-legacy.service`, fix or remove the legacy state, and switch again. The import can be skipped entirely with [`services.userborn.importLegacyState`](#opt-services.userborn.importLegacyState)` = false`.
diff --git a/nixos/modules/services/networking/cloudflared.nix b/nixos/modules/services/networking/cloudflared.nix
index 26662e563356..91271be6e064 100644
--- a/nixos/modules/services/networking/cloudflared.nix
+++ b/nixos/modules/services/networking/cloudflared.nix
@@ -154,6 +154,7 @@ let
       '';
     };
   };
+
 in
 {
   imports = [
@@ -311,6 +312,9 @@ in
                 description = ''
                   Ingress rules.
 
+                  The order of these rules can not be controlled, use
+                  [](#opt-services.cloudflared.tunnels._name_.ingressList) for that.
+
                   See [Ingress rules](https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/configuration/local-management/ingress/).
                 '';
                 example = {
@@ -318,6 +322,74 @@ in
                   "*.anotherone.com" = "http://localhost:80";
                 };
               };
+
+              ingressList = lib.mkOption {
+                type =
+                  with lib.types;
+                  listOf (submodule {
+                    options = {
+                      inherit originRequest;
+
+                      hostname = lib.mkOption {
+                        type = with lib.types; nullOr str;
+                        default = null;
+                        description = ''
+                          Hostname to match.
+
+                          If not specified, all hostnames will be matched.
+                        '';
+                        example = "*.example.com";
+                      };
+
+                      service = lib.mkOption {
+                        type = lib.types.str;
+                        description = ''
+                          Service to pass the traffic.
+
+                          See [Supported protocols](https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/configuration/local-management/ingress/#supported-protocols).
+                        '';
+                        example = "http://localhost:80, tcp://localhost:8000, unix:/home/production/echo.sock, hello_world or http_status:404";
+                      };
+
+                      path = lib.mkOption {
+                        type = with lib.types; nullOr str;
+                        default = null;
+                        description = ''
+                          Path filter.
+
+                          If not specified, all paths will be matched.
+                        '';
+                        example = "/*.(jpg|png|css|js)";
+                      };
+                    };
+                  });
+                default = [ ];
+                description = ''
+                  Ingress rules, matched in order. The first rule matching a request is used, so
+                  more specific rules (e.g. with a `path`) must come before more general ones.
+                  Rules from [](#opt-services.cloudflared.tunnels._name_.ingress) are matched
+                  after these.
+
+                  See [Ingress rules](https://developers.cloudflare.com/cloudflare-one/connections/connect-apps/configuration/local-management/ingress/).
+                '';
+                example = lib.literalExpression ''
+                  [
+                    {
+                      hostname = "app.example.com";
+                      path = "/api/.*";
+                      service = "http://localhost:8080";
+                    }
+                    {
+                      hostname = "app.example.com";
+                      service = "http://localhost:3000";
+                    }
+                    {
+                      hostname = "*.example.com";
+                      service = "http://localhost:80";
+                    }
+                  ]
+                '';
+              };
             };
           }
         )
@@ -373,7 +445,8 @@ in
           warp-routing = filterConfig tunnel.warp-routing;
           originRequest = filterConfig tunnel.originRequest;
           ingress =
-            (map (
+            (map (rule: filterConfig (filterConfig rule)) tunnel.ingressList)
+            ++ (map (
               key:
               {
                 hostname = key;
diff --git a/nixos/tests/cloudflared.nix b/nixos/tests/cloudflared.nix
index 2b0d9af0c160..663242d998f1 100644
--- a/nixos/tests/cloudflared.nix
+++ b/nixos/tests/cloudflared.nix
@@ -8,22 +8,58 @@
     {
       services.cloudflared = {
         enable = true;
-        tunnels.attrs = {
-          credentialsFile = "/dev/null";
-          default = "http_status:404";
-          ingress = {
-            "b.example.com" = "http://localhost:1";
-            "*.example.com" = "http://localhost:2";
-            "a.example.com" = {
-              service = "http://localhost:3";
-              originRequest.noTLSVerify = true;
+        tunnels = {
+          attrs = {
+            credentialsFile = "/dev/null";
+            default = "http_status:404";
+            ingress = {
+              "b.example.com" = "http://localhost:1";
+              "*.example.com" = "http://localhost:2";
+              "a.example.com" = {
+                service = "http://localhost:3";
+                originRequest.noTLSVerify = true;
+              };
             };
           };
+          list = {
+            credentialsFile = "/dev/null";
+            default = "http_status:404";
+            ingressList = [
+              {
+                hostname = "app.example.com";
+                path = "/api/.*";
+                service = "http://localhost:8080";
+              }
+              {
+                hostname = "app.example.com";
+                service = "http://localhost:3000";
+              }
+              {
+                hostname = "*.example.com";
+                service = "http://localhost:80";
+              }
+            ];
+          };
+          both = {
+            credentialsFile = "/dev/null";
+            default = "http_status:404";
+            ingress."*.example.com" = "http://localhost:2";
+            ingressList = [
+              {
+                hostname = "app.example.com";
+                service = "http://localhost:1";
+              }
+            ];
+          };
         };
       };
 
       # no internet access in the VM
-      systemd.services.cloudflared-tunnel-attrs.wantedBy = lib.mkForce [ ];
+      systemd.services = {
+        cloudflared-tunnel-attrs.wantedBy = lib.mkForce [ ];
+        cloudflared-tunnel-list.wantedBy = lib.mkForce [ ];
+        cloudflared-tunnel-both.wantedBy = lib.mkForce [ ];
+      };
 
       environment.systemPackages = [ pkgs.cloudflared ];
     };
@@ -47,5 +83,19 @@
         assert matched_service(config, "https://a.example.com/") == "http://localhost:3"
         assert matched_service(config, "https://b.example.com/") == "http://localhost:2"
         assert matched_service(config, "https://example.org/") == "http_status:404"
+
+    with subtest("Rules given as a list keep their order"):
+        config = config_of("list")
+        machine.succeed(f"cloudflared tunnel --config {config} ingress validate")
+        assert matched_service(config, "https://app.example.com/api/users") == "http://localhost:8080"
+        assert matched_service(config, "https://app.example.com/") == "http://localhost:3000"
+        assert matched_service(config, "https://other.example.com/") == "http://localhost:80"
+        assert matched_service(config, "https://example.org/") == "http_status:404"
+
+    with subtest("Rules given as a list come before those given as an attribute set"):
+        config = config_of("both")
+        machine.succeed(f"cloudflared tunnel --config {config} ingress validate")
+        assert matched_service(config, "https://app.example.com/") == "http://localhost:1"
+        assert matched_service(config, "https://other.example.com/") == "http://localhost:2"
   '';
 }
