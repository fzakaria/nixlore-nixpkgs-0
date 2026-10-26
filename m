From: "tevass" <tevass@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nodejs_22,nodejs_24,nodejs_26: apply October security updates
Date: Mon, 26 Oct 2026 13:53:22 +0000
Message-ID: <579225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579225
X-GitHub-Login: tevass
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply the October 2026 Node.js security updates to the Node.js attributes in `staging-next`, with dependency overrides scoped to Node.js.

- Update `nodejs_24` / `nodejs-slim_24` from 24.21.0 to **24.22.1**, using the signed upstream source checksum.
- Keep the existing corrected source versions **22.23.4** and **26.12.1**.
- Use shared **c-ares 1.34.9** for all three lines. The existing 1.34.8 shared library otherwise bypasses the c-ares update bundled with the Node.js security releases.
- Apply the existing shared Brotli patch for **CVE-2026-111497** to Node.js 24 as well. Node.js 22/26 already use that patch.
- Preserve the default/LTS and latest aliases; no major-version migration is introduced.

The corresponding Node.js 24 update (#576777), global Brotli fix (#576792), and global c-ares update (#576217) have already landed in `staging`. This proposes bringing the fixes to the Node.js attributes in `staging-next` while keeping the library overrides local to Node.js, following the critical-security mass-rebuild route in CONTRIBUTING.md. Exact reverse-dependency rebuild counts have not been measured. These temporary overrides can be removed when the global library fixes reach this branch.

Release references:
- https://nodejs.org/en/blog/vulnerability/october-2026-security-releases
- https://nodejs.org/en/blog/release/v24.22.1
- https://github.com/c-ares/c-ares/releases/tag/v1.34.9

### Validation

- Verified signed manifests for all three Node.js versions with the release keyring pinned by `update.nix`; their source hashes match the Nix definitions.
- Verified the actual Node.js 24.22.1 source archive, c-ares 1.34.9 archive, and Brotli patch checksums.
- Evaluated all ten Node.js attributes/aliases for `aarch64-darwin`, `aarch64-linux`, and `x86_64-linux`; instantiated the three lines and their version tests. Evaluation is not a build on those platforms.
- Checked local Node.js 24 patches with GNU patch. The configured treefmt checks (nixfmt, nixf-diagnose, keep-sorted, and EditorConfig) and `git diff --check` passed.
- Native c-ares 1.34.9 build passed on `aarch64-darwin`.

The full Node.js 24 build was attempted with:
```console
nix-build -A nodejs_24 -A nodejs-slim_24.tests.version --no-out-link --cores 6 --max-jobs 1
```
Compilation completed. The 5 Python tool tests and 254 native C++ tests passed. The JavaScript suite finished with **5,464 passing cases and one failure**, `parallel/test-worker-memory`:
```text
AssertionError [ERR_ASSERTION]: Unexpected memory overhead
start rss: 17369104
finish rss: 99226888
assertion: finishStats.rss / startStats.rss < 5
```
The DNS NUL-byte, TLS hostname-verification, and Brotli regression tests passed in that run. The memory assertion stopped `checkPhase`, so the overall Nix build failed; installation and the `passthru` version test were not reached. No tests were disabled.

The identical memory test also fails in an existing cached Nix Node.js 24.21.0 binary on this machine, while it passes in a separately installed upstream 24.22.1 binary. The test file is byte-identical between 24.21.0 and 24.22.1. This is diagnostic evidence, not a full controlled rebuild of the base revision; the exact cause of the RSS difference remains unconfirmed.

The local daemon had sandboxing disabled and rejected a client override from the untrusted user. These were **not sandboxed builds**. Native Node.js 22/26 builds, Linux builds, NixOS tests, and reverse-dependency builds were not run.

### Review status and automation disclosure

Ready for maintainer review. The successful repository CI checks do not replace Node.js package builds: the local worker-memory failure and the remaining validation limitations documented above are still unresolved. This PR is not an assertion that the full Node.js build passed.

Prepared with **OpenAI Codex (GPT-6)**. The code, commit messages, this description, and validation helpers were AI-assisted. Both commits include `Assisted-by: Codex (GPT-6)`. Validation used Nix, treefmt, GPG, GNU patch, and Python helpers for checksum/manifest comparison, selective source extraction, and an isolated run of the unchanged upstream worker-memory test. These helpers do not replace the full build or human review; their results and limits are stated above.

## Things done

- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/579225
base-commit: 99ece1895d6a5b05a178b29f5e5acf09b5e288f6
