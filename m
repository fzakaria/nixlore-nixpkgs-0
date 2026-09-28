From: "Pablito2020" <Pablito2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] prometheus-exporters: fix dns when using systemd-resolved
Date: Mon, 28 Sep 2026 13:20:48 +0000
Message-ID: <567874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567874
X-GitHub-Login: Pablito2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`AF_UNIX` is required for hostname resolution when using `systemd-resolved` through `nss-resolve`, since `libnss_resolve` communicates with `systemd-resolved` over a Unix-domain Varlink socket (see: https://man7.org/linux/man-pages/man8/nss-resolve.8.html )

Without it, services may still have IPv4/IPv6 connectivity but fail to resolve names handled by `systemd-resolved`, such as Tailscale MagicDNS records.

Technically, DNS only breaks when we have the systemd-resolved dns stub listener disabled ( config.services.resolved.settings.Resolve.DNSStubListener = false), since disabling the DNS stub makes the NSS/Varlink path particularly relevant.

However, conditionally adding `AF_UNIX` based on that setting (resolved + disabled DNSStubListener) seems unnecessarily complex for a very small reduction in the service's allowed address families.

Allowing `AF_UNIX` unconditionally is simpler and avoids surprising DNS failures with `nss-resolve`.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/567874
base-commit: f45c6f04c2f013f004bf94e284e95d72898d9393
