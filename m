From: "albertbogusz" <albertbogusz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] dotnet: Fix Zsh completions and generate native completions for SDK 10+
Date: Tue, 01 Dec 2026 10:27:49 +0000
Message-ID: <596042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596042
X-GitHub-Login: albertbogusz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#289753 added Zsh shell completions by vendoring the snippets from [Microsoft's docs](https://learn.microsoft.com/en-us/dotnet/core/tools/enable-tab-autocomplete#zsh-1). This is meant to be included in `.zshrc` and it calls `compdef` itself. `installShellCompletion` instead installs the completions as autoloaded files in `site-functions`, and `compinit` only registers those if the first line has a `#compdef` tag (AFAIK).

This adds `#compdef dotnet`, renames the function to `_dotnet` to match the installed filename, and drops the now-redundant `compdef` call.

You can test this in a clean `zsh -f` with only the file as `_dotnet` in `fpath`, after `compinit`:
```zsh
mkdir -p /tmp/f
cp pkgs/development/compilers/dotnet/completions/dotnet.zsh /tmp/f/_dotnet
zsh -f -c '
fpath=(/tmp/f $fpath)
autoload -U compinit
compinit -D -u
echo $_comps[dotnet]
'
```
Before this prints nothing. After this prints `_dotnet`.

Also, since .NET 10, the SDK can generate [native completion scripts](https://learn.microsoft.com/en-us/dotnet/core/tools/enable-tab-autocomplete#configure-shells-to-use-native-completions) via `dotnet completions script <shell>` for PowerShell, Bash, Zsh, Fish, and Nushell. This makes the wrapper now use them instead of the older vendored "dynamic" ones. Nushell is also only installed for SDK 11+ as the .NET 10 output is broken and was only fixed in dotnet/sdk#54743 (shipped in 11).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/596042
base-commit: 37be004304c89b995d428915b40038668a40c9ad
