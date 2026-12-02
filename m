From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/ipa: init
Date: Wed, 02 Dec 2026 21:22:24 +0000
Message-ID: <596813.patch.7678b5a6d651@nixpkgs.nixlore.dev>
In-Reply-To: <596813@nixpkgs.nixlore.dev>
References: <596813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596813/commits/7678b5a6d6514b570b605f7cee607a6724cbe00f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add a basic NixOS VM test for the `security.ipa` module covering:

- `ipa-activation.service` CA certificate installation and
  `/etc/krb5.keytab` handling
- Generated `/etc/ipa/default.conf`, `/etc/krb5.conf`, `/etc/ldap.conf`,
  Chromium policy, `/etc/ipa/nssdb`, and `/bin/{bash,zsh}` symlinks
- FreeIPA client CLI tools (`ipa`, `ipa-join`, `ipa-getkeytab`)

There is no easy way of running an actual FreeIPA server for these
tests (unless we want to pull and run a Docker image or something), so
this is only a minimal set of functionality tests for the client module.

Assisted-by: Antigravity (Gemini 4 Hydrogen)
(cherry picked from commit 10876eae503941911d2844dcfe7e72efbd26eac7)
---
 nixos/tests/all-tests.nix |  1 +
 nixos/tests/ipa.nix       | 81 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 82 insertions(+)
 create mode 100644 nixos/tests/ipa.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0d1929e25c92..b9380d135e0f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -922,6 +922,7 @@ in
   iocaine = runTest ./iocaine.nix;
   iodine = runTest ./iodine.nix;
   iosched = runTest ./iosched.nix;
+  ipa = runTest ./ipa.nix;
   ipv6 = runTest ./ipv6.nix;
   irqbalance = runTest ./irqbalance.nix;
   isolate = runTest ./isolate.nix;
diff --git a/nixos/tests/ipa.nix b/nixos/tests/ipa.nix
new file mode 100644
index 000000000000..2fb5cfb33a63
--- /dev/null
+++ b/nixos/tests/ipa.nix
@@ -0,0 +1,81 @@
+{ lib, pkgs, ... }:
+let
+  domain = "example.com";
+  realm = "EXAMPLE.COM";
+  server = "ipa.example.com";
+  basedn = "dc=example,dc=com";
+
+  caCert =
+    pkgs.runCommand "ipa-ca.crt"
+      {
+        nativeBuildInputs = [ pkgs.openssl ];
+      }
+      ''
+        openssl req -x509 -newkey rsa:2048 -nodes \
+          -keyout key.pem -out "$out" -days 365 \
+          -subj "/O=${realm}/CN=Certificate Authority"
+      '';
+in
+{
+  name = "ipa";
+
+  meta.maintainers = with lib.maintainers; [
+    s1341
+    benley
+  ];
+
+  nodes.machine =
+    { pkgs, ... }:
+    {
+      networking.hostName = "client";
+      networking.domain = domain;
+
+      security.ipa = {
+        enable = true;
+        certificate = caCert;
+        inherit
+          domain
+          realm
+          server
+          basedn
+          ;
+      };
+
+      environment.systemPackages = [
+        pkgs.nss.tools
+      ];
+    };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("multi-user.target")
+
+    # On first boot without /etc/krb5.keytab, ipa-activation copies the CA cert
+    # and intentionally fails with instructions to join the domain.
+    machine.succeed("test -f /etc/ipa/ca.crt")
+    machine.fail("systemctl is-active ipa-activation.service")
+
+    # Verify generated configuration files and NSS DB
+    machine.succeed("grep -q 'realm=${realm}' /etc/ipa/default.conf")
+    machine.succeed("grep -q 'default_realm = ${realm}' /etc/krb5.conf")
+    machine.succeed("grep -q 'URI ldaps://${server}' /etc/ldap.conf")
+    machine.succeed("grep -q 'AuthServerWhitelist' /etc/chromium/policies/managed/freeipa.json")
+    machine.succeed("certutil -L -d /etc/ipa/nssdb | grep -q '${realm} IPA CA'")
+
+    # Verify tmpfiles shell symlinks
+    machine.succeed("test -x /bin/bash")
+    machine.succeed("test -x /bin/zsh")
+
+    # Verify FreeIPA client CLI tools and Python runtime
+    machine.succeed("ipa --help >/dev/null")
+    machine.succeed("ipa-join --help >/dev/null")
+    machine.succeed("ipa-getkeytab --help >/dev/null")
+
+    # Once /etc/krb5.keytab is present, ipa-activation succeeds
+    machine.succeed(
+        "printf 'addent -password -p host/client.${domain}@${realm} -k 1 -e aes256-cts-hmac-sha1-96\\nsecret\\nwkt /etc/krb5.keytab\\nquit\\n' | ktutil"
+    )
+    machine.succeed("systemctl restart ipa-activation.service")
+    machine.succeed("systemctl is-active ipa-activation.service")
+  '';
+}
