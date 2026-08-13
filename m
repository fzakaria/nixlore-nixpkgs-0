From: "JojOatXGME" <JojOatXGME@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Upgrade from NixOS 25.05 to NixOS 25.11+ breaks certificate from ACME module, preventing httpd from starting
Date: Thu, 13 Aug 2026 22:38:42 +0000
Message-ID: <552460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552460
X-GitHub-Login: JojOatXGME
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure if you still want to fix it, but the migration from NixOS 25.05 seems to be broken:

- NixOS 25.05 has **no `acme-success` marker**, causing the creation of a self-signed certificate via `minica` after the upgrade.
- The file **`cert.pem` is a symlink to `fullchain.pem`** on NixOS 25.05 (and also in the current version)
  https://github.com/NixOS/nixpkgs/blob/ac62194c3917d5f474c1a844b6fd6da2db95077d/nixos/modules/security/acme/default.nix#L580
- Due to that symlink, **the following line truncates the content of `cert.pem` before reading it**, effectively deleting the certificate which has just been created.
  https://github.com/NixOS/nixpkgs/blob/a8e65fb37d7758b0e03416638d58720a6b1a7f2a/nixos/modules/security/acme/default.nix#L429

As a result, the Apache HTTP Server (_httpd_) is unable to start. Since ACME needs the webserver to create new certificates, the system is stuck. All services using the certificate are broken until manual intervention. This seems to happen whenever upgrading NixOS 25.05 to any newer version while using the ACME module with the web challenge.
```
[ssl:emerg] [...] AH02565: Certificate and private key ***:443:0 from /var/lib/acme/default/fullchain.pem and /var/lib/acme/default/key.pem do not match
```
**Workaround:** I resolved the issue on my system by deleting the symlink and rebooting the system.
```bash
sudo rm /var/lib/acme/default/cert.pem
sudo reboot
```
## Things done

_Unfortunately, I did not have a strong enough system (with the Nix package manager) at hand to build and test everything._

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/552460
base-commit: 2db4ad647b2cd2388f213d1c8e21cf8dd54ddc42
