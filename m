From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: add support connections via Multipath TCP
Date: Sat, 02 Aug 2025 18:44:37 +0000
Message-ID: <430438.patch.02942b58964f@nixpkgs.nixlore.dev>
In-Reply-To: <430438@nixpkgs.nixlore.dev>
References: <430438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430438/commits/02942b58964f1e804c3013bf19679f48343c9a94
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/doc/manual/release-notes/rl-2605.section.md   | 13 +++++++++++++
 .../modules/services/web-servers/nginx/default.nix  | 12 ++++++++++++
 .../services/web-servers/nginx/vhost-options.nix    | 11 +++++++++++
 3 files changed, 36 insertions(+)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index 5220d49e71e2..e567023792c6 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -320,6 +320,19 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
 
 - `mdbook-linkcheck` has been removed as it is unmaintained and incompatible with the latest version of `mdbook`. Users can instead migrate to `mdbook-linkcheck2`.
 
+- `services.nginx` now support connections via Multipath TCP (MPTCP). This requires Linux kernel since version 5.6 and the `angie` package.
+  Examlpe configuration:
+  ```
+    services.nginx = {
+      package = pkgs.angie;
+      virtualHosts."example.com" = {
+        multipath = true;
+      };
+    };
+  ```
+
+  Note: it is required to specify only once on one of the hosts.
+
 - `glibc` has been updated to version 2.42.
 
   This version no longer makes the stack executable when a shared library requires this. A symptom
diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 6be3703d91da..21e50d784769 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -399,6 +399,7 @@ let
                     "deferred"
                     "fastopen"
                     "http2"
+                    "multipath"
                     "proxy_protocol"
                     "so_keepalive"
                     "ssl"
@@ -415,6 +416,7 @@ let
           + optionalString (ssl && vhost.http2 && oldHTTP2) "http2 "
           + optionalString ssl "ssl "
           + optionalString vhost.default "default_server "
+          + optionalString vhost.multipath "multipath "
           + optionalString vhost.reuseport "reuseport "
           + optionalString proxyProtocol "proxy_protocol "
           + optionalString (extraParameters != [ ]) (concatStringsSep " " extraParameters)
@@ -1374,6 +1376,16 @@ in
           '';
         }
 
+        {
+          assertion =
+            cfg.package.pname != "angie" && versionAtLeast cfg.package.version "1.10.0"
+            -> all (host: !host.multipath) (attrValues virtualHosts);
+          message = ''
+             Option services.nginx.virtualHosts.<name>.multipath requires angie version
+            1.10.0 or above.
+          '';
+        }
+
         {
           # The idea is to understand whether there is a virtual host with a listen configuration
           # that requires ACME configuration but has no HTTP listener which will make deterministically fail
diff --git a/nixos/modules/services/web-servers/nginx/vhost-options.nix b/nixos/modules/services/web-servers/nginx/vhost-options.nix
index c197e2d42838..cfcfe31afc9c 100644
--- a/nixos/modules/services/web-servers/nginx/vhost-options.nix
+++ b/nixos/modules/services/web-servers/nginx/vhost-options.nix
@@ -274,6 +274,17 @@ with lib;
       '';
     };
 
+    multipath = mkOption {
+      type = types.bool;
+      default = false;
+      description = ''
+        Enables accepting connections via Multipath TCP (MPTCP),
+        supported in the Linux kernel since version 5.6. This
+        parameter is incompatible with quic.
+        It is required to specify only once on one of the hosts.
+      '';
+    };
+
     reuseport = mkOption {
       type = types.bool;
       default = false;
