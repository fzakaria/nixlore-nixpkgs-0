From: "shgew" <shgew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] traefik: 3.7.15 -> 3.7.16
Date: Sat, 24 Oct 2026 23:09:31 +0000
Message-ID: <578556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578556
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update Traefik from 3.7.15 to 3.7.16.

Release notes: https://github.com/traefik/traefik/releases/tag/v3.7.16

Fixes the high-severity [GHSA-hrpp-p4fc-wwf8](https://github.com/traefik/traefik/security/advisories/GHSA-hrpp-p4fc-wwf8), affecting Traefik 3.0.0 through 3.7.15. ForwardAuth and ingress-nginx `auth-url` authentication requests could reuse an auth-server connection authenticated as another client when using NTLM or Kerberos/Negotiate.

Validation on x86_64-linux:
- `nix-build -A traefik --no-out-link` succeeded.
- `traefik version` reports 3.7.16 and linux/amd64.
- `nix-build -A traefik.tests --no-out-link` passed: Docker-container routing and dynamic-configuration routing both succeeded. The VM test script completed in approximately 90 seconds.

Automation: the version and hash bump and the build and test runs were done with oh-my-pi (OpenAI gpt-6.1-sol); the commit carries an `Assisted-by:` trailer. The diff and test results were reviewed before submission.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/578556
base-commit: 4cfce042592cd4ef3c2cc09de922c56d425fd6c1
