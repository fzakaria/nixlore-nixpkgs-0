From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/acme: disable recursive lookups for DNS01 propagation check
Date: Sat, 14 Nov 2026 15:00:50 +0000
Message-ID: <588219.patch.95342d13ffae@nixpkgs.nixlore.dev>
In-Reply-To: <588219@nixpkgs.nixlore.dev>
References: <588219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588219/commits/95342d13ffae556803aba3041fa10ee137de0e6f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When the propagation check starts and the recursive nameserver is queried
it can immediately see NXDOMAIN as long as the token has not propagated
yet. The resolver can then cache that negative result for longer than the
propagation check runs, failing the DNS01 challenge.
---
 .../manual/release-notes/rl-2611.section.md   |  4 ++
 nixos/modules/security/acme/default.md        |  4 +-
 nixos/modules/security/acme/default.nix       | 54 ++++++++++++++++---
 nixos/tests/acme/dns01.nix                    |  2 +-
 4 files changed, 55 insertions(+), 9 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 93116a7f4c20..1a7b141791a6 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -327,6 +327,10 @@
   If you pass raw `lego` flags through `security.acme.*.extraLegoFlags`, `security.acme.*.extraLegoRunFlags`, or `security.acme.*.extraLegoRenewFlags`, update them for the `lego` 5.x CLI.
   In particular, `lego renew` has been replaced by the renewal mode of `lego run`.
   The certificate identifiers formed by `domain` and `extraDomainNames` must be unique and canonical to avoid repeated renewals. Use IDNA A-labels for internationalized domain names and RFC 5952 notation for IPv6 addresses.
+  The `security.acme.*.dnsPropagationCheck` option has been split into two options:
+    - `security.acme.*.dnsAuthoritativePropagationCheck` checks propagation by querying the zone's authoritative nameservers directly.
+    - `security.acme.*.dnsRecursivePropagationCheck` checks propagation through recursive DNS resolvers, which may return cached records until their TTL expires. This option is disabled by default.
+  Users who previously disabled `dnsPropagationCheck` should review which checks they want to disable and configure the corresponding new options. Disabling both preserves the previous behavior.
 
 - `authentik` has been updated to 2026.5.3, which changes the default listen address from `0.0.0.0` to `[::]`.
   IPv4-only deployments might need to adjust their listen settings.
diff --git a/nixos/modules/security/acme/default.md b/nixos/modules/security/acme/default.md
index 25cc60c59372..cc5967f84fe9 100644
--- a/nixos/modules/security/acme/default.md
+++ b/nixos/modules/security/acme/default.md
@@ -198,7 +198,7 @@ docs, we will provide a fully self-hosted example using bind.
     dnsProvider = "rfc2136";
     environmentFile = "/var/lib/secrets/certs.secret";
     # We don't need to wait for propagation since this is a local DNS server
-    dnsPropagationCheck = false;
+    dnsAuthoritativePropagationCheck = false;
   };
 }
 ```
@@ -275,7 +275,7 @@ you will set them as defaults
     dnsProvider = "rfc2136";
     environmentFile = "/var/lib/secrets/certs.secret";
     # We don't need to wait for propagation since this is a local DNS server
-    dnsPropagationCheck = false;
+    dnsAuthoritativePropagationCheck = false;
   };
 
   # For each virtual host you would like to use DNS-01 validation with,
diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index 100e7d714c5a..e6e58d4a06ef 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -252,8 +252,10 @@ let
               "--dns"
               data.dnsProvider
             ]
-            ++ lib.optionals (!data.dnsPropagationCheck) [
+            ++ lib.optionals (!data.dnsAuthoritativePropagationCheck) [
               "--dns.propagation.disable-ans"
+            ]
+            ++ lib.optionals (!data.dnsRecursivePropagationCheck) [
               "--dns.propagation.disable-rns"
             ]
             ++ lib.optionals (data.dnsResolver != null) [
@@ -673,6 +675,25 @@ let
       };
     in
     {
+      imports = [
+        ../../misc/assertions.nix
+        (lib.mkRemovedOptionModule [ "dnsPropagationCheck" ] ''
+          This option has been split into `dnsAuthoritativePropagationCheck`
+          and `dnsRecursivePropagationCheck`
+
+          The authoritative check queries the zone's authoritative nameservers
+          directly to verify that they serve the updated DNS records. The
+          recursive check queries your locally configured DNS resolvers, which
+          may still return cached records until their TTL expires.
+
+          If you previously disabled `dnsPropagationCheck`, review
+          which propagation checks you intended to skip and disable the
+          corresponding new options. To preserve the previous behavior, you
+          may need to disable both `dnsAuthoritativePropagationCheck` and
+          `dnsRecursivePropagationCheck`.
+        '')
+      ];
+
       options = {
         validMinDays = lib.mkOption {
           type = lib.types.nullOr lib.types.int;
@@ -860,12 +881,28 @@ let
           '';
         };
 
-        dnsPropagationCheck = lib.mkOption {
+        dnsAuthoritativePropagationCheck = lib.mkOption {
           type = lib.types.bool;
-          inherit (defaultAndText "dnsPropagationCheck" true) default defaultText;
+          inherit (defaultAndText "dnsAuthoritativePropagationCheck" true) default defaultText;
           description = ''
-            Toggles lego DNS propagation check, which is used alongside DNS-01
-            challenge to ensure the DNS entries required are available.
+            Toggles lego's authoritative DNS propagation check, which is used
+            alongside DNS-01 challenge to ensure the DNS entries required are
+            available.
+          '';
+        };
+
+        dnsRecursivePropagationCheck = lib.mkOption {
+          type = lib.types.bool;
+          inherit (defaultAndText "dnsRecursivePropagationCheck" false) default defaultText;
+          description = ''
+            Toggles lego's recursive DNS propagation check, which is used
+            alongside DNS-01 challenge to ensure the DNS entries required are
+            available.
+
+            :::{.warning}
+            Recursive DNS queries can result in negative caching, which can
+            break the propagation check.
+            :::
           '';
         };
 
@@ -1141,7 +1178,12 @@ in
         let
           certs = lib.attrValues cfg.certs;
         in
-        [
+        cfg.defaults.assertions
+        ++ (lib.foldlAttrs (
+          assertions: _: cert:
+          assertions ++ cert.assertions
+        ) [ ] cfg.certs)
+        ++ [
           {
             assertion = cfg.acceptTerms;
             message = ''
diff --git a/nixos/tests/acme/dns01.nix b/nixos/tests/acme/dns01.nix
index 66c590e19601..d73a3bdd3791 100644
--- a/nixos/tests/acme/dns01.nix
+++ b/nixos/tests/acme/dns01.nix
@@ -82,7 +82,7 @@ in
         security.acme.certs."${domain}" = {
           domain = "*.${domain}";
           dnsProvider = "exec";
-          dnsPropagationCheck = false;
+          dnsAuthoritativePropagationCheck = false;
           environmentFile = pkgs.writeText "wildcard.env" ''
             EXEC_PATH=${dnsScript}
             EXEC_POLLING_INTERVAL=1
