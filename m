From: "kajusnau" <kajusnau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] cosmic: sort and refactor package attrs, fix libcosmicAppHook wrapping
Date: Tue, 23 Jun 2026 18:47:06 +0000
Message-ID: <534694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534694
X-GitHub-Login: kajusnau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- **libcosmicAppHook**:
   fix binary wrapping being silently skipped for packages with `separateDebugInfo = true;` (introduced in #518637).
   The hook's bool guard fired on the debug output first (which has no `bin/`), then skipped the real output.
   Replaced with a per-prefix guard so each derivation output is wrapped independently. Also adds debug logging throughout the hook.
   This also fixes `cosmic-player` failing to open video files - `GST_PLUGIN_SYSTEM_PATH_1_0` was never being set because the wrapping was silently skipped on the real output.

   Example output before and after for `cosmic-player`:
   ```sh
   nix build .#cosmic-player
   # Before
   $ tree -a result/bin
   result/bin
   └── cosmic-player
   # After
   $ tree -a result/bin
   result/bin
   ├── cosmic-player
   └── .cosmic-player-wrapped
   ```
- **cosmic-***:
   Sort package attributes into a consistent order across packages.
   The sorting is somewhat arbitrary (inspired by cosmic-applets) and opinionated, I admit. That being said, I think it cleans up the code and makes it easier to inspect at a glance.
- **cosmic-{edit,ext-tweaks,files,initial-setup,player,store,term}**:
   Add missing `env.VERGEN_GIT_SHA`
- **cosmic-app-library**:
   Fix naming (cosmic-applibrary -> cosmic-app-library)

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
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/534694
base-commit: 622ba6ab305aa78b988756b89d7c2e71579f3558
