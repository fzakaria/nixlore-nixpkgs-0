From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ca: set {NIX_,}SSL_CERT_FILE
Date: Sat, 24 Oct 2026 20:45:45 +0000
Message-ID: <578494.patch.f07d5a186490@nixpkgs.nixlore.dev>
In-Reply-To: <578494@nixpkgs.nixlore.dev>
References: <578494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578494/commits/f07d5a186490b9429dfa8791e48c69ba690ed53d
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now, nss-cacert updates need to go though staging and
changes to `security.pki.caCertificateBlacklist` (like in #576390
or like custom user preferences) are not directly picked up
by applications using the `cacert` package.

This `NIX_` environment variable is patched-in in packages like pythons `certifi`
to override the ca bundle at runtime. Additionally also the SSL_CERT_FILE
is defined too, for packages supporting it out of the box.

Without this change `certifi` still uses an old version of the ca bundle:
```
❯ nix-shell -p python3Packages.certifi --command 'diff -u $(python -m certifi) /etc/ssl/certs/ca-bundle.crt'
--- /nix/store/6x3vic5vm4jzp29yna1qkp0xmf3qm35i-nss-cacert-3.126/etc/ssl/certs/ca-bundle.crt    1970-01-01 01:00:01.000000000 +0100
+++ /etc/ssl/certs/ca-bundle.crt        1970-01-01 01:00:01.000000000 +0100
@@ -1758,8 +1758,15 @@

 Comodo AAA Services root
 Traditional PEM block omitted: this certificate is not trusted for authenticating servers.
-Trusted for:
+Rejected for:
+  - 1.3.6.1.5.5.7.3.1 (RFC5280: serverAuth key usage)
+  - 1.3.6.1.5.5.7.3.2 (RFC5280: clientAuth key usage)
+  - 1.3.6.1.5.5.7.3.3 (RFC5280: codeSigning key usage)
   - 1.3.6.1.5.5.7.3.4 (RFC5280: emailProtection key usage)
+  - 1.3.6.1.5.5.7.3.8 (RFC5280: timeStamping key usage)
+  - 1.3.6.1.5.5.7.3.5 (RFC2459: ipsecEndSystem key usage)
+  - 1.3.6.1.5.5.7.3.6 (RFC2459: ipsecTunnel key usage)
+  - 1.3.6.1.5.5.7.3.7 (RFC2459: ipsecUser key usage)

<and some more>
 ```

With this change `certifi` uses the same bundle as the module system
configures:

```
❯ nix-shell -p python3Packages.certifi --command 'diff -u $(NIX_SSL_CERT_FILE=/etc/ssl/certs/ca-bundle.crt python -m certifi) /etc/ssl/certs/ca-bundle.crt'
<no diff>
```

Co-authored-by: Sandro Jäckel <sandro.jaeckel@gmail.com>
---
 nixos/modules/security/ca.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/nixos/modules/security/ca.nix b/nixos/modules/security/ca.nix
index f634b9766961..5e0c5e5a3856 100644
--- a/nixos/modules/security/ca.nix
+++ b/nixos/modules/security/ca.nix
@@ -110,6 +110,16 @@ in
 
       # P11-Kit trust source.
       environment.etc."ssl/trust-source".source = "${cacertPackage.p11kit}/etc/ssl/trust-source";
+
+      environment.variables = {
+        SSL_CERT_FILE = "/etc/ssl/certs/ca-bundle.crt";
+        NIX_SSL_CERT_FILE = "/etc/ssl/certs/ca-bundle.crt";
+      };
+
+      systemd.globalEnvironment = {
+        SSL_CERT_FILE = "/etc/ssl/certs/ca-bundle.crt";
+        NIX_SSL_CERT_FILE = "/etc/ssl/certs/ca-bundle.crt";
+      };
     })
     { security.pki.caBundle = caBundle; }
   ];
