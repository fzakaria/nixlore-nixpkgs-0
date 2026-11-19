From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/ec2-metadata-fetcher: bound the IMDS fetch
Date: Thu, 19 Nov 2026 23:39:18 +0000
Message-ID: <590664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590664
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`fetch-ec2-metadata` gave its four metadata requests no `--connect-timeout`. When IMDS doesn't answer, because it's disabled with `HttpEndpoint=disabled` or a firewall drops its packets, each request waits for the kernel's TCP connect timeout, and `multi-user.target` comes about 7 minutes late.

- Every request now connects within 1 s and finishes within 5 s.
- The token and validation loops keep their retries, but stop after 30 s in total, so IMDS still gets time to come up after launch.
- When IMDS doesn't answer, the fetcher logs `the EC2 instance metadata service is unreachable, not fetching instance metadata.` and fails, so `fetch-ec2-metadata` shows as failed. Nothing requires it, and the boot carries on.

`systemd-analyze` for the default Amazon image, booted in QEMU without a metadata server:

| | total | userspace | `fetch-ec2-metadata` |
|---|---|---|---|
| master | 7 min 22.3 s | 7 min 15.4 s | 7 min 4.8 s |
| this PR | 46.7 s | 40.4 s | 30.1 s |

Tests:

- A new `ec2-image` subtest drops packets to IMDS and starts `multi-user.target` again. The target starts while `fetch-ec2-metadata` fails within the cap, logs the line and writes no metadata. With IMDS back, a restart fetches the metadata.
- `ec2-image`, including the IPv6 fallback, and `ec2-nixops` pass.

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
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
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
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590664
base-commit: 2786a2a72088ecf32aea5b3ec52099e6a7cff78f
