From: "onnimonni" <onnimonni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/github-runners: optionally reuse a GitHub App runner's registration
Date: Sun, 11 Oct 2026 14:43:08 +0000
Message-ID: <572837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572837
X-GitHub-Login: onnimonni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

Closes #572836.

Adds an opt-in `services.github-runners.<name>.githubApp.reuseRegistration` option (default `false`). With it, a non-ephemeral GitHub App runner keeps its registration across restarts, as a `tokenFile` runner already does. Today an App runner de-registers on every stop and registers again on every start, which costs about 4s of API calls and `Runner.Listener configure` per start.

- **`unconfigure-github-app`:** when the credential files (`.credentials`, `.credentials_rsaparams`, `.runner`) exist and `.nixos-current-config.json` matches the current registration config, it logs "Reusing the existing runner registration.", cleans the work directory and exits. `configure` then skips registration because there is no `.new-token`. Otherwise it behaves exactly as before.
- **Registration config:** for these runners only, it also includes `githubApp.{id,login}`, so changing the App or login triggers a new registration. Other runners' config hash is unchanged, so they don't re-register on upgrade.
- **`ExecStopPost`:** instead of de-registering, it drops the credential files when `$SERVICE_RESULT != success`. A failed run (for example, credentials revoked on GitHub) therefore registers again on the next start instead of looping.
- **`ephemeral` runners** are unaffected: they still register for every job.

To keep the registration over a reboot, the runner's state directory has to persist (the option description says so).

**Test:** `nixosTests.github-runner` gains a `test-app-reuse` runner. The test seeds its state directory with credential files and the matching config link, then starts the unit. It asserts the reuse message in the journal, then that the failed run (fake credentials) drops `.runner`. It also asserts the unit has no de-registering `ExecStopPost`.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests]: `nix-build -A nixosTests.github-runner` passes (test script finished in 26.48s)
  - [ ] [Package tests] at `passthru.tests`
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`): not applicable
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

Motivation: a NixOS CI host with 8 persistent App runners and a tmpfs root re-registered every runner on every boot.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/572837
base-commit: 6f94896334917d50a6cdbcc4a1d9eb05eb75f4bd
