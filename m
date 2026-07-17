From: "iniw" <iniw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] writers: separate `writeNu`'s shebang from script contents
Date: Fri, 17 Jul 2026 16:02:36 +0000
Message-ID: <542991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542991
X-GitHub-Login: iniw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Summary

Nushell scripts can attach documentation comments to their `main` function, similarly to Rust:
```nu
# Doc comment example
def main [] {}
```
These comments are displayed by `--help` and related commands.

Until now, `writeNu` placed the script contents directly after the generated shebang. A script beginning with a doc
comment therefore produced a file like this:
```nu
#!/nix/store/…/bin/nu
# Doc comment example
def main [] {}
```
Because both lines begin with `#` and there is no blank line separating them, Nushell interprets the shebang as part of
the doc comment attached to `main`. As a result, the shebang unexpectedly appears in the command's help output.

Users can work around this by manually starting their Nix string with an extra newline:
```nix
pkgs.writers.writeNu "hello" ''

# Doc comment example
def main [] {}
''
```
However, the significance of that leading newline is not obvious. It looks like incidental whitespace that someone may
reasonably remove later.

This change makes `writeNu` always insert a blank line after the shebang, for both its direct and options-based forms.
This keeps the shebang separate from any documentation attached to `main` without requiring callers to know about the
Nushell parsing quirk.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/542991
base-commit: 8b97844863674a15d5d3febc35c5736a7fc10ae1
