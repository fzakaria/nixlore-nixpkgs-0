From: "MrQubo" <MrQubo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elixir: elixir and erlang versions are not in sync
Date: Sun, 31 May 2026 17:09:35 +0000
Message-ID: <526423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/526423
X-GitHub-Login: MrQubo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Describe the bug

`elixir` in nixpkgs comes from `beam.packages.erlang_27.beamPackages`. But `erlang` package is `erlang_28`.
This means that the straightforwards method of using `elixir` and `erlang` without any version pinning can break some builds.

### Steps to reproduce

After `nix-shell -p erlang -p elixir`:

`elixir --version`:
```
Erlang/OTP 27 [erts-15.2.7.8] [source] [64-bit] [smp:12:12] [ds:12:12:10] [async-threads:1] [jit:ns]

Elixir 1.18.4 (compiled with Erlang/OTP 27)
```
`erl`:
```
Erlang/OTP 28 [erts-16.4] [source] [64-bit] [smp:12:12] [ds:12:12:10] [async-threads:1] [jit:ns]

Eshell V16.4 (press Ctrl+G to abort, type help(). for help)
```
### Expected behaviour

`elixir` should be kept in sync with `erlang`.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

I'm trying to compile gleam application using [gleam2nix](https://github.com/mtoohey31/gleam2nix/blob/main/build-gleam-program.nix) and that's the error I got:

Error log
```
  Compiling file_system

14:48:11.865 [error] beam/beam_load.c(150): Error loading module 'Elixir.Hex':
  corrupt atom table



14:48:11.899 [error] beam/beam_load.c(150): Error loading module 'Elixir.Hex':
  corrupt atom table


Shall I install Hex? (if running non-interactively, use "mix local.hex --force") [Yn]
Could not start Hex. Try fetching a new version with "mix local.hex" or uninstalling it with "mix archive.uninstall hex.ez"

14:48:17.586 [error] beam/beam_load.c(150): Error loading module 'Elixir.Hex':
  corrupt atom table



14:48:17.632 [error] beam/beam_load.c(150): Error loading module 'Elixir.Hex':
  corrupt atom table



14:48:17.633 [error] beam/beam_load.c(150): Error loading module 'Elixir.Mix.Tasks.Hex':
  corrupt atom table


** (UndefinedFunctionError) function Hex.start/0 is undefined (module Hex is not available). Did you mean:

      * Mix.Hex.start/0

    Hex.start()
    (mix 1.18.4) lib/mix/hex.ex:60: Mix.Hex.start/0
    (mix 1.18.4) lib/mix/dep/loader.ex:189: Mix.Dep.Loader.with_scm_and_app/5
    (mix 1.18.4) lib/mix/dep/loader.ex:141: Mix.Dep.Loader.to_dep/4
    (elixir 1.18.4) lib/enum.ex:1714: Enum."-map/2-lists^map/1-1-"/2
    (mix 1.18.4) lib/mix/dep/loader.ex:364: Mix.Dep.Loader.mix_children/3
    (mix 1.18.4) lib/mix/dep/loader.ex:18: Mix.Dep.Loader.children/1
    (mix 1.18.4) lib/mix/dep/converger.ex:97: Mix.Dep.Converger.all/4
error: Shell command failure

There was a problem when running the shell command `mix`.
```
Overriding `elixir` to `beamPackages.elixir` fixes the issue.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.33, NixOS, 26.05 (Yarara), 26.05.590.ec942ba042da`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - channels(nix): `""`
 - channels(root): `"home-manager-26.05.tar.gz, home-manager-unstable, nixos-26.05, nixos-hardware, nixos-unstable, nixvim-26.05.tar.gz, nur, nvf, plasma-manager, x86-manpages-nix"`
 - nixpkgs: `/nix/store/5hd4k8g2kgwvx3skc2m8f4hgn3p02v1v-nixos-26.05/nixos`

### Notify maintainers

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/526423
