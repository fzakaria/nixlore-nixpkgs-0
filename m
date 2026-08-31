From: "ReStranger" <ReStranger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/9] pi-coding-agent: build with bun
Date: Mon, 31 Aug 2026 21:46:38 +0000
Message-ID: <558575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558575
X-GitHub-Login: ReStranger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

   ### pi-coding-agent: build with bun

   Switch `pi-coding-agent` from Node wrapper to upstream's `bun` compiled binary (`build:binary`).

   **Changes:**
   - Add `bun` to `nativeBuildInputs`
   - `buildPhase`: after `npm run build --workspace=packages/coding-agent`
```bash
bun build --compile --no-compile-autoload-bunfig --target=bun-linux-x64-baseline \
./dist/bun/cli.js ./src/utils/image-resize-worker.ts --outfile $TMPDIR/pi
 ```
   identical to upstream packages/coding-agent/package.json#build:binary (src/bun/cli.ts → dist/bun/cli.js after
 tsgo), keeps existing tsgo/npmDepsHash/modelData logic intact
 - postInstall: install -Dm755 $TMPDIR/pi $out/bin/pi (replaces Node wrapper), copy package.json +
   theme/assets/export-html to $out/share/pi for PI_PACKAGE_DIR (required for VERSION and interactive mode)
 - postFixup: wrapProgram $out/bin/pi --set PI_PACKAGE_DIR $out/share/pi (keeps ripgrep/fd in PATH,
   PI_SKIP_VERSION_CHECK/PI_TELEMETRY)
 - meta.description: ... (bun compiled)

 Why:
 Upstream ships a standalone bun --compile binary as the primary distribution. The previous Node wrapper required a
 Node runtime in closure and diverged from dist/bun/cli.ts / restore-sandbox-env / registerBunOAuthFlows path. Bun
 binary is faster cold start, single file, and matches how upstream tests/releases pi. No hash changes,
 npmDepsHash/modelData untouched.

 For package updates please link to a changelog or describe changes, this helps your fellow maintainers discover
 breaking updates.
 - Changelog: https://github.com/earendil-works/pi/blob/v0.84.4/packages/coding-agent/CHANGELOG.md
 - No breaking config changes, drop-in replacement for bin/pi.

 Things done

- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] x86_64-darwin
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
 - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
 - [x] Tested basic functionality of all binary files, usually in ./result/bin/
 ```
 pi --version via versionCheckHook
 ```
(doInstallCheck = true + writableTmpDirAsHomeHook), PI_PACKAGE_DIR set correctly.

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
AI disclosure: PR description was partially drafted with pi-coding-agent (gpt-5.4), reviewed and edited by me before posting.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/558575
base-commit: dd845c5f00a4bd7008841b9b9ac071ff64d117e5
