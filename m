From: "LisaScheers" <LisaScheers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] authentik: 2025.12.6 -> 2026.5.3
Date: Sat, 23 May 2026 23:27:50 +0000
Message-ID: <523484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523484
X-GitHub-Login: LisaScheers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update authentik to 2026.5.3.

Changelog: https://docs.goauthentik.io/releases/2026.5
GitHub release: https://github.com/goauthentik/authentik/releases/tag/version%2F2026.5.3

Notable packaging changes:
- switch authentik to Python 3.14, matching upstream's requirement
- build the new Rust `authentik` worker/all-in-one binary and include it in the `ak` wrapper runtime path
- build the Go server as `authentik-server`, matching upstream's `lifecycle/ak` lookup, while keeping an `authentik -> authentik-server` compatibility symlink in the proxy output
- use a clang stdenv for the Rust worker because `aws-lc-fips-sys` fails its FIPS delocation step with the default GCC stdenv
- use the generated Go client from the authentik monorepo under `packages/client-go`
- update the generated Go and TypeScript clients and hashes
- remove the obsolete client-go patch now included upstream
- remove local Python dependency overrides; nixpkgs now has the required `djangorestframework`, `twilio`, and `dramatiq` versions
- add a release note for the upstream breaking listen-address default change

Automation disclosure: this PR was prepared with assistance from OpenAI Codex, with manual review and validation before submission.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

Notes:
- Previously built `.#authentik` and `.#authentik.outposts.{ldap,proxy,radius}` on both x86_64-linux and aarch64-linux.
- Previously ran `nixpkgs-review pr 523484 --package authentik --package authentik.outposts.ldap --package authentik.outposts.proxy --package authentik.outposts.radius` on x86_64-linux and aarch64-linux; 4 packages built on each platform.
- After the Rust worker and server-wrapper changes, built `authentik.worker`, `authentik.proxy`, and `authentik` with `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-build ... --system x86_64-linux --max-jobs 0`.
- Checked the generated `ak` wrapper includes the worker path before the proxy path, so `ak worker` resolves the Rust `authentik` binary while direct users of `authentik.proxy/bin/authentik` keep working.
- Verified that plain `rustPlatform.buildRustPackage` with the default GCC stdenv fails in `aws-lc-fips-sys`; the clang stdenv override builds successfully.
- Ran `git diff --check`.
- Evaluated `pkgs.authentik.version` as `2026.5.3`.
- Evaluated dependency versions from nixpkgs: `djangorestframework 3.17.1`, `twilio 9.10.9`, `dramatiq 2.1.0`.
- Built `authentik.proxy.goModules` with `NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1 nix-build -A authentik.proxy.goModules --no-out-link`.
- I did not find an existing authentik NixOS test in `nixos/tests`.
- `ak --help` starts the wrapper, but authentik bootstrap requires runtime configuration/PostgreSQL, so I am not marking binary functionality as fully tested.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/523484
base-commit: 94ae3b6683917eda355d74e2346b71a6b09f7381
