From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/acme: change default keyType to ec384 (P-384)
Date: Thu, 03 Dec 2026 17:19:43 +0000
Message-ID: <597121.patch.49b6d93f68c5@nixpkgs.nixlore.dev>
In-Reply-To: <597121@nixpkgs.nixlore.dev>
References: <597121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597121/commits/49b6d93f68c5621ded03dcefb86e0665da11caf7
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's encrypt uses P-384 as root and intermediate certifiactes, ZeroSSL
as the other free ACME provider also seems to support this.

Without engaging too much in the security/cryptography news (P-256 may be broken or may be not)
this seems a sensible way to ensure providing secure certificates to users.
This also uses the full potential of the most often used certificate chain.

While P-384 is slower than P-256, the current security environment seems
to strongly recommend moving to P-384.


This reverts the change https://github.com/NixOS/nixpkgs/pull/83121 made
content-wise.
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 2 ++
 nixos/modules/security/acme/default.nix           | 2 +-
 nixos/tests/acme/http01-builtin.nix               | 3 ++-
 3 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 1661cc9e8369..56515bbd7e8c 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -366,6 +366,8 @@
     - `security.acme.*.dnsRecursivePropagationCheck` checks propagation through recursive DNS resolvers, which may return cached records until their TTL expires. This option is disabled by default.
   Users who previously disabled `dnsPropagationCheck` should review which checks they want to disable and configure the corresponding new options. Disabling both preserves the previous behavior.
 
+- `security.acme` now has `ec384` as default `keyType` instead of `ec256`. This regenerates all ACME certificates including their keys. This also changes the ACME account.
+
 - `authentik` has been updated to 2026.5.3, which changes the default listen address from `0.0.0.0` to `[::]`.
   IPv4-only deployments might need to adjust their listen settings.
   Deployments running the server and worker in the same network namespace must also set at least the worker
diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index e6e58d4a06ef..ab17ff6365bf 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -811,7 +811,7 @@ let
 
         keyType = lib.mkOption {
           type = lib.types.str;
-          inherit (defaultAndText "keyType" "ec256") default defaultText;
+          inherit (defaultAndText "keyType" "ec384") default defaultText;
           description = ''
             Key type to use for private keys.
             For an up to date list of supported values check the --key-type option
diff --git a/nixos/tests/acme/http01-builtin.nix b/nixos/tests/acme/http01-builtin.nix
index cac184dc72d2..fa4dc63b7af5 100644
--- a/nixos/tests/acme/http01-builtin.nix
+++ b/nixos/tests/acme/http01-builtin.nix
@@ -103,6 +103,7 @@ in
           # Note: This test is making the assumption that the acme module will create
           # the account directory regardless of internet connectivity or server reachability.
           legacy_account_hash.configuration = {
+            security.acme.certs."${config.networking.fqdn}".keyType = "ec256";
             security.acme.defaults.server = lib.mkForce null;
           };
 
@@ -395,7 +396,7 @@ in
           check_permissions(builtin, cert, "acme")
 
       with subtest("Handles keyType change correctly"):
-          check_key_bits(builtin, cert, 256)
+          check_key_bits(builtin, cert, 384)
 
           builtin.succeed("systemctl stop renew-triggered.target")
           switch_to(builtin, "keytype")
