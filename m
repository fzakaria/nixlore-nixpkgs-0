From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] t3code: use nixpkgs Chromium for browser previews
Date: Mon, 02 Nov 2026 17:58:41 +0000
Message-ID: <582335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582335
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #582297.

T3 Code downloads a headless browser whose FHS interpreter and shared-library lookup do not work on NixOS without nix-ld or manual patching. Use nixpkgs’ existing source-built `chromium` package for Linux previews and HTML rendering instead. The browser can receive nixpkgs security updates independently of T3 Code releases, without introducing another pinned browser build or maintenance role.

Both the renderer and `t3 browser setup` use the packaged executable. Setup no longer diagnoses stale cached downloads. `t3code.browser` exposes the Chromium dependency.

The generated AppArmor profile matches Chromium’s exact canonical executable, rather than its launcher script. Its name and filename include that executable’s store hash, so an upstream cache-only profile or a profile for another store result cannot cause setup to skip registration. Older profiles remain available to other installations. No broad store-path wildcard is used.

Integration applies on x86_64-linux and aarch64-linux. Darwin and unsupported Linux systems retain the upstream browser lookup without evaluating Chromium’s unsupported dependencies.

Validation with T3 Code v0.1.6 and Chromium 156.0.8078.79:

- `nix-build -A t3code -A t3code.tests.browser --no-out-link` passed with sandboxing enabled on x86_64-linux. The VM test checks setup with an empty cache, setup with a stale downloaded browser that must not execute, and page rendering plus a screenshot as a normal user with Chrome’s sandbox enabled. The VM has no nix-ld configuration.
- A source-level compatibility probe exercised T3’s actual screenshot and layout-measurement functions, plus Playwright incognito and persistent contexts and screenshots. These passed with the sandbox enabled. The browser service made zero download requests and created no browser cache.
- A separate AppArmor-enabled NixOS VM loaded the profile exported by the patched `PreviewBrowserHost.ts`, launched Chromium, and confirmed the generated profile through `/proc/<pid>/attr/current`. A restricted-host filesystem fixture also checks legacy/current profile detection and browser-store updates. A full Ubuntu restricted-userns test is not claimed.
- The runtime closure retains the existing Chromium outputs and no private `t3code-browser` derivation.
- ARM Linux substitutions evaluate. Darwin and i686 evaluation retain the original lookup. No ARM or Darwin build, or desktop UI test, is claimed.
- `nixfmt --check` and `git diff --check` pass.

Code, tests, commit messages, description, and the local compatibility/AppArmor probes were assisted by Codex (gpt-6.1-sol).

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/582335
base-commit: 1e8d9abcdcfa3e99630590209920653cc165a5dc
