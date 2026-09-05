From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] tuple: install CLI on Darwin
Date: Sat, 05 Sep 2026 14:36:50 +0000
Message-ID: <560220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560220
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The `tuple` CLI is a command-line tool that controls a running Tuple desktop app. You can use it to start and join calls, manage contacts, capture the shared screen, stream the transcript of a captured call, search past calls, post notifications into a call, and run an MCP server so AI coding agents can drive Tuple on your behalf.
>
> The CLI talks to the desktop app over a local socket - **there’s no network call to Tuple’s servers**. The app must be running and signed in for commands to work.

https://docs.tuple.app/cli/overview

nix run
```console
$ NIXPKGS_ALLOW_UNFREE=1 nix run --impure .#tuple -- --help
Tuple CLI for managing contacts, calls, and application state.

Usage:
  tuple [command]

Available Commands:
  call          Call lifecycle
  completion    Generate the autocompletion script for the specified shell
  connect       Connect an AI agent to your Tuple session
  contacts      People and availability
  help          Help about any command
  mcp           Start MCP server over stdin/stdout
  notifications External call notifications
  reaction      Send a sound reaction
  rooms         Rooms and persistent spaces
  screen        Screen operations
  state         Show current application state
  transcription Manage call transcriptions
  whoami        Print the authenticated user's identity

Flags:
      --env string      Tuple environment: "prod", "staging", or "dev" (env TUPLE_ENV; otherwise defaults from the binary name, e.g. tuple-dev)
      --format string   output format: "default", "json", or "table" (default "default")
  -h, --help            help for tuple
  -H, --host string     daemon socket to connect to (env TUPLE_HOST, default "/tmp/tuple.sock")

Use "tuple [command] --help" for more information about a command.
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/560220
base-commit: a4a1cab11303f63c77b941b76bec5306f2edf5b9
