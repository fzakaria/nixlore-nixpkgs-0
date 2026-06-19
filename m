From: "znaniye" <znaniye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/github-runners: GitHub App authentication and multi-org runners
Date: Fri, 19 Jun 2026 18:25:59 +0000
Message-ID: <533377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533377
X-GitHub-Login: znaniye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds three options to `services.github-runners.<name>`:

1. **`githubApp` authentication** as an alternative to `tokenFile`. When set,
   the service derives a short-lived installation access token from the App's
   private key on every start, uses it to fetch a fresh runner registration
   token, registers the runner, and de-registers it again on stop. The PEM
   private key is deployed as a secret and is never copied into the Nix store.
   This avoids keeping a long-lived PAT on the host and pairs well with
   ephemeral runners.

2. **`count`** to fan a single entry out into several identical runner
   services. `github-runner-<name>` is kept unchanged for `count == 1` and
   suffixed `github-runner-<name>-<n>` for `count > 1`, each registering under
   a distinct runner name. Pairs well with ephemeral runners.

3. **`orgs`** to serve several organisations (or repositories) from a single
   entry. Each entry fans out into one systemd service per org and replica,
   named `github-runner-<name>-<org>-<n>`. The entry-level `githubApp` (or
   `tokenFile`) is shared across every org and only the App `login` changes per
   org (defaulting to the attribute name), so one GitHub App installed on
   multiple orgs serves all of them. The per-org `count` defaults to the
   entry-level `count`. Leaving `orgs` empty keeps the existing single-runner
   behaviour unchanged.

### Context

This brings the multi-org consumption shape of the soon-to-be-removed srvos
runner role (nix-community/srvos#836, nix-community/srvos#837) into nixpkgs.
Rather than a dedicated top-level module, multi-org lives inside the existing
`attrsOf submodule`: the entry key plays the role of srvos's `name`, and a
single GitHub App fans out across orgs directly.

Backward compatible: an entry without `orgs` (and with the default `count = 1`)
produces the exact same unit name and directories as before, so existing
runners do not re-register.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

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
GitHub: https://github.com/NixOS/nixpkgs/pull/533377
base-commit: c668710f7277fc9e158a21e339cb92a25fafc3c9
