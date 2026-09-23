From: "emzbtw" <emzbtw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] glance: 0.8.5 -> 0.8.6
Date: Wed, 23 Sep 2026 12:19:48 +0000
Message-ID: <566169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566169
X-GitHub-Login: emzbtw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the glance dashboard from 0.8.5 to 0.8.6. Upstream release notes: https://github.com/glanceapp/glance/releases/tag/v0.8.6

Notable upstream fixes include an X-Forwarded-For spoofing issue that allowed rate-limit bypass for auth, plus a number of widget fixes (Reddit, docker-containers, RSS thumbnails, `base-url` manifest path).

Because glance 0.8.6 requires Go >= 1.27.1 (go.mod: `go 1.27.1`) while the default `buildGoModule` Go is 1.26.7, this switches the package to `buildGo127Module`, following the same pattern as `evcc` and `ktailctl`.

Diff: https://github.com/glanceapp/glance/compare/v0.8.5...v0.8.6

## Things done

- Built on platform:
  - [x] x86_64-linux
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests]. (nixosTests.glance is attached via `passthru.tests` and will run in CI; not run locally)
- [ ] Ran `nixpkgs-review` on this PR.
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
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

Verified locally:
```
nix build --impure --expr '(import ./. {}).glance'
./result/bin/glance --version
# v0.8.6
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/566169
base-commit: 38ba69c57e5eb8b8d1ed3b3a26c7c84dbbdcb8dd
