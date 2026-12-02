From: "DaVinci42" <DaVinci42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] various: unbreak packages on darwin (5/8)
Date: Wed, 02 Dec 2026 03:16:14 +0000
Message-ID: <596391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596391
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tracking #580596

Unbreak on `aarch64-darwin`:
- `batmon`
- `bic`
- `cdk-go`
- `flex-ndax`
- `go-mtpfs`
- `hof` (add `libredirect.hook` + `iana-etc` in `postInstall` for `/etc/protocols` and `/etc/services` in Darwin sandbox)
- `http-scanner` (`__darwinAllowLocalNetworking = true`)
- `i3lock-color`

Restrict to Linux:
- `gapcast` (upstream exits immediately with `Invalid operative system: needed GNU/Linux` when `runtime.GOOS != "linux"`)

Local verification (`aarch64-darwin`):
- Built all 8 unbroken packages with `--option sandbox relaxed` and passed `nixpkgs-review --option sandbox relaxed` (8/8)
- Smoke-tested all built binaries (`batmon --version`, `bic -v` + REPL, `cdk --help`, `nDAX -h`, `go-mtpfs -h`, `hof version`, `kafka-http-scanner --help`, `i3lock-color --version`) and verified `otool -L`

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/596391
base-commit: 86e38a3849282c1cc46ac42b608685be8293153c
