From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/acme: change default keyType to ec384 (P-384)
Date: Wed, 09 Dec 2026 23:19:40 +0000
Message-ID: <600089.patch.7ce5afd54bbd@nixpkgs.nixlore.dev>
In-Reply-To: <600089@nixpkgs.nixlore.dev>
References: <600089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600089/commits/7ce5afd54bbd9eeede3dc7415e8dff6c3427b2aa
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's Encrypt uses P-384 as root and intermediate certifiactes, ZeroSSL
as the other free ACME provider also seems to support this.

It's not fully clear, but specutatively P-256 is (far) less secure than
currently believed[^1][^2][^3]. Moving to P-384 is also recommened by
Let's Encrypt[^4]. Google announced that Chrome will stop trusting CA
keys using P-256.
This also justifies the more slower and more CPU intensive nature of
P-384.

This reverts the change https://github.com/NixOS/nixpkgs/pull/83121 made
content-wise.

[^1]: https://www.nsa.gov/Press-Room/Press-Releases-Statements/Press-Release-View/Article/4662430/nsa-advises-immediate-transition-to-post-quantum-cryptography-to-protect-nation/
[^2]: https://words.filippo.io/nsa-advisory/
[^3]: https://www.schneier.com/blog/archives/2026/12/nsa-urging-transition-to-post-quantum-cryptography.html
[^4]: https://letsencrypt.org/2026/12/03/crypto-algorithms

(cherry picked from commit e1a9b2941216ae042e213dedec56caadf5810438)
---
 nixos/doc/manual/release-notes/rl-2611.section.md | 3 +++
 nixos/modules/security/acme/default.nix           | 2 +-
 nixos/tests/acme/http01-builtin.nix               | 2 +-
 3 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index 3f9f56323e12..4a449c064c90 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -373,6 +373,9 @@
 - `security.acme.*.accountKeyType` is now a separate option that specifies the key type used for the ACME account, rather than reusing `seurity.acme.*.keyType`. If you previously modified `security.acme.*.keyType`, you should also set `security.acme.*.accountKeyType` to the same value to ensure that the existing ACME account continues to be used.
   Users who have configured a CAA DNS record with an explicit `accountUri` tag are only affected, if they previously set `security.acme.*.keyType` to a custom value. To avoid any issues, you can either update the CAA record or set `security.acme.*.accountKeyType` to the value previously configured for `security.acme.*.keyType`.
 
+- The default value of `security.acme.*.keyType` has changed from `ec256` to `ec384`. This regenerates all ACME certificates and their associated keys. The account key retains the `ec256` default.
+  If you use DANE, update your TLSA records to match the newly generated certificates.
+
 - `authentik` has been updated to 2026.5.3, which changes the default listen address from `0.0.0.0` to `[::]`.
   IPv4-only deployments might need to adjust their listen settings.
   Deployments running the server and worker in the same network namespace must also set at least the worker
diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index 57704933df40..4a868b325bde 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -817,7 +817,7 @@ let
 
         keyType = lib.mkOption {
           type = lib.types.str;
-          inherit (defaultAndText "keyType" "ec256") default defaultText;
+          inherit (defaultAndText "keyType" "ec384") default defaultText;
           description = ''
             Key type to use for private keys.
             For an up to date list of supported values check the --key-type option
diff --git a/nixos/tests/acme/http01-builtin.nix b/nixos/tests/acme/http01-builtin.nix
index 53283335cbb8..026301d4465b 100644
--- a/nixos/tests/acme/http01-builtin.nix
+++ b/nixos/tests/acme/http01-builtin.nix
@@ -392,7 +392,7 @@ in
           check_permissions(builtin, cert, "acme")
 
       with subtest("Handles keyType change correctly"):
-          check_key_bits(builtin, cert, 256)
+          check_key_bits(builtin, cert, 384)
 
           builtin.succeed("systemctl stop renew-triggered.target")
           switch_to(builtin, "keytype")
