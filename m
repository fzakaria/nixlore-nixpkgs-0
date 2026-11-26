From: "suorcd" <suorcd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] angie: 1.12.5 -> 1.12.6
Date: Thu, 26 Nov 2026 22:04:11 +0000
Message-ID: <593881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593881
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump angie from 1.12.5 to 1.12.6. Two lines change in `pkgs/servers/http/angie/default.nix`, the `version` and the source `hash`. Nothing else moves.

Upstream release notes are at https://en.angie.software/news/releases/angie-1-12-6/

The security fix, quoted from the upstream changelog.

> Security: when the "ssl_early_data" directive was used in the HTTP module, a client might cause excessive CPU usage (CVE-2026-132779); the fix was ported from nginx 1.31.10.

The other nine entries are bugfixes, five of them in HTTP/3 proxying, with the rest covering an SSL proxy CPU spin, the cache loader, spurious kernel TLS alerts and two missing Prometheus metrics.

###### Test results

The build succeeded on x86_64-linux and all three `passthru.tests` passed, 42 `must succeed` and 3 `must fail` steps with 0 failures.

- `angie.passthru.tests.angie.basic`
- `angie.passthru.tests.angie.http3`
- `angie.passthru.tests.angie-api`, including the load-bearing check that `.angie.version` reports 1.12.6

Both patches inherited from `pkgs/servers/http/nginx/generic.nix` still apply, at the same offsets as 1.12.5. A backport to release-26.05 is wanted, since this carries a security fix and the rest are bugfixes. PR #558139 inserts a line directly above `version`, so whichever of the two merges second needs a one-line rebase.

Assisted-by: Hermes Agent (deepseek-v4.1-flash)

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/593881
base-commit: 6f4ef493fc52705c9d6ddaf737c1f69c11383907
