From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/ca: set {NIX_,}SSL_CERT_FILE
Date: Sat, 24 Oct 2026 20:45:44 +0000
Message-ID: <578494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578494
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right now, nss-cacert updates need to go though staging and changes to `security.pki.caCertificateBlacklist` (like in #576390 or like custom user preferences) are not directly picked up by applications using the `cacert` package.

This environment variable is patched-in in packages like pythons `certifi` to override the ca bundle at runtime.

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
❯ nix-shell -p python3Packages.certifi --command 'diff -u $(NIX_SSL_CERT_FILE=/etc/ssl/certs/ca-bundle.crt python -m certifi) /etc/ssl/certs/ca-bundle.crt' <no diff>
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578494
base-commit: 5d730b7835c1c618cc79e72fbd38d8493a620f0e
