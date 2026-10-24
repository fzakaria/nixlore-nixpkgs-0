From: "0x4bs3nt" <0x4bs3nt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] zen-browser: init at 1.23.4b
Date: Sat, 24 Oct 2026 15:55:23 +0000
Message-ID: <578360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578360
X-GitHub-Login: 0x4bs3nt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds [Zen Browser](https://zen-browser.app/) 1.23.4b, a Firefox-based browser with workspaces.

[Upstream release](https://github.com/zen-browser/desktop/releases/tag/1.23.4b)

The package builds from source using the shared Mozilla builder and exposes `zen-browser` as the wrapped application.

- Enables PGO and LTO, including Zen UI training and upstream's pinned JetStream extended corpus.
- Includes all 41 locales from the official Linux release, combining pinned Mozilla translations with Zen's translations.
- Adds an updater for Zen, its required Firefox version, translation and corpus revisions, and source/dependency hashes.
- Registers `nixosTests.zen-browser`, also exposed through `zen-browser-unwrapped.tests.zen-browser`.

### Previous reviews and maintenance

This follows the earlier discussions in #347222 and #363992, particularly the [revert explanation](https://github.com/NixOS/nixpkgs/pull/347222#issuecomment-2508814428).

The runtime closure is approximately 1.5 GiB on x86_64-linux. It excludes the compiler toolchains, Node.js, prepared browser source and profiling corpus, addressing the previous concern about build dependencies entering the runtime closure.

The updater was tested both when already current and with deliberately stale versions, revisions and hashes in a temporary checkout. It does not replace security review of upstream updates.

I am willing to maintain this package, including timely security updates. No active Nixpkgs committer has yet agreed to co-maintain it. pkgs/README.md requires a committer among the maintainers of browser forks who actively reviews, merges and backports updates. The contribution-guidelines checkbox remains unchecked for this reason.

### Known limitations

- No Google Safe Browsing, Google Location Service or Mozilla API keys are bundled. **Google Safe Browsing threat-list updates and hash lookups are unavailable.** Network geolocation uses the shared Mozilla builder's beaconDB configuration. Acceptance of this limitation requires review.
- `aarch64-linux` package and test evaluation passed, but I have not built or run the browser on ARM. ARM build and runtime coverage is requested.
- The profiling configuration uses upstream's Linux extended corpus; this is not a claim of identical performance or binaries.

### Validation

- Full x86_64-linux source build with PGO and LTO passed.
- Rendering, JavaScript, H.264 playback, Zen UI initialization, version, telemetry and wrapper-policy checks passed.
- All 41 locales are present. Packaged localization resources match the official Linux release byte for byte.
- Runtime checks passed for eight locales, including Arabic and Hebrew RTL behavior. Persisted language switching across restarts also passed.
- The registered NixOS container test passed, including page loading, audio checks and screenshot capture.
- `nixpkgs-review --tests` reviewed both commits together on x86_64-linux: two packages and one test passed, with no failures. Existing validated build outputs were reused.
- CI-configured formatting, nixf-diagnose, EditorConfig, keep-sorted, ShellCheck, Bash/Nix parsing, `git diff --check`, metadata checks and `nixpkgs-vet` passed.

The release/advisory check on October 24, 2026 matched Zen 1.23.4b's required Firefox 158.0.1 against [MFSA 2026-111](https://www.mozilla.org/en-US/security/advisories/mfsa2026-111/). [MFSA 2026-116](https://www.mozilla.org/en-US/security/advisories/mfsa2026-116/) concerns Firefox for Android 158.0.2.

### AI assistance

Codex partly assisted with implementation and research, using GPT-6-Astra and GPT-6. The commits include `Assisted-by:` trailers.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/578360
base-commit: 12bd5de301d4e97f2970004eecde038ed17e856e
