From: "roman-16" <roman-16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] proton-cli: 2.2.3 -> 3.4.0
Date: Sun, 16 Aug 2026 23:25:05 +0000
Message-ID: <553470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553470
X-GitHub-Login: roman-16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream renamed the command to `proton` and keeps `proton-cli` as a second
name, so `subPackages`, `mainProgram` and the completions move with it and
`proton-cli` becomes a symlink in `$out/bin`. The attribute stays
`pkgs.proton-cli`.

2.10.0 dropped the embedded CAPTCHA webview - login opens the verification page
in your own browser instead. So the build tag, the `preBuild` script, the
`overrideModAttrs` that kept it out of the vendor fetch, `pkg-config` and the
whole GTK/WebKit `buildInputs` block go too. It's a plain Go build now, and the
closure drops from 843.8 MiB to 57.7 MiB.

3.0.0 reworks the command line, which is most of what the release note covers:
`--output` is the response format on every command and the commands that write
files take `--dest`/`--dest-dir`, no secret is accepted as a flag value any
more, Pass listings no longer print secrets under `--output json`, an empty
list is `[]`, and a few subcommands moved. 3.4.0 changes what an all-day
calendar event means.

`meta.description` follows the guidelines in the manual: one sentence, no
trailing punctuation. `meta.homepage` is now the documentation site upstream
publishes, which carries the docs, the changelog and an API reference.

The first commit is unrelated to the bump: `postInstall` runs the binary it
just built to generate completions, which the build machine can't do when
cross-compiling. It now uses the same predicate stdenv already applies to
`doInstallCheck`. No-op natively.

Changelog: https://github.com/roman-16/proton-cli/blob/main/CHANGELOG.md

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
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
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Disclosure per the automation/AI policy: this summary and the changes it
describes were written with pi 0.84.2, 0.84.4 and 0.85.0 (Anthropic
claude-opus-5), with `nix-update` for the version and hashes. Every commit
carries an `Assisted-by:` trailer, and I reviewed the diff before submitting.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/553470
base-commit: d9bc0cb02b18afd4bbeec0e2fa63d5507862638f
