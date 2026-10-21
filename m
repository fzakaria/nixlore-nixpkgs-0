From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] siyuan: 3.8.2 -> 3.8.12
Date: Wed, 21 Oct 2026 14:37:58 +0000
Message-ID: <576868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576868
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps SiYuan from 3.8.2 to 3.8.12. 3.8.10 and earlier are still in the affected range of
the advisories published since 2026-11-14; 3.8.12 is the current patched release.

Changelogs: [v3.8.9](https://github.com/siyuan-note/siyuan/releases/tag/v3.8.9),
[v3.8.10](https://github.com/siyuan-note/siyuan/releases/tag/v3.8.10),
[v3.8.11](https://github.com/siyuan-note/siyuan/releases/tag/v3.8.11),
[v3.8.12](https://github.com/siyuan-note/siyuan/releases/tag/v3.8.12)

3.8.9 migrates notebooks to a new document title mode and 3.8.11 raises the database format
to 16/17, so every client sharing the data has to be upgraded before the workspace is
opened by either version. Back up the workspace first: rolling back means restoring a
pre-upgrade snapshot. See [title mode details](https://github.com/siyuan-note/siyuan/issues/19938).

fixes #573663, #569840, #567651, #564878, #564491, #568140, #568136, #570422, #579129, #587342, #584438, #588134, #590413

Packaging:

- `electron_44` and `pnpm_12` (`fetcherVersion = 5`, NixOS/nixpkgs#565315), as
  `app/package.json` declares. With the default Electron 43 pasting is broken, and v5 avoids
  the pnpm `v11/links` JSONC failure on aarch64-darwin. Supersedes #566176.
- pandoc: the 347 MiB archive upstream bundles is replaced by a symlink to nixpkgs' pandoc
  (~138 MiB store path). `set-pandoc-path.patch` is regenerated, and the `gulu`
  `modPostBuild` workaround is dropped because upstream now copies with `CopyWritable`.
- OCR (new in 3.8.7): the models are prefetched from upstream's `scripts/ocr-assets.json`
  because `beforePack` cannot download inside the sandbox. 3.8.12 loads onnxruntime
  in-process in the kernel, so the `siyuan-ocr` worker is no longer built and the patch that
  did so on 3.8.11 is dropped. The default onnxruntime build is used as-is.
- wrapper: `--chdir` is dropped. It made `process.cwd()` the store's resources directory and
  broke relative Markdown paths given on the command line.
- the kernel no longer ships the unused `apigen` and `harmony` binaries.

`passthru.updateScript` runs `nix-update` and then refreshes `ocr-assets.json` from the
release; see `update.sh`.

Prepared with CodeBuddy Code 2.171.0 (Hy4-Preview) and Codex CLI 0.164.0-0.170.0 (GPT-5,
DeepSeek-V4.1-Flash); reviewed before submission.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

`nixpkgs-review` built `siyuan` on x86_64-linux and aarch64-darwin
([x86_64-linux](https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/45389933869),
[aarch64-darwin](https://github.com/mtul0729/nixpkgs-review-gha/actions/runs/45393953683)).
aarch64-linux is still deferred: `electron-unwrapped-44.11.5` is not in `cache.nixos.org` for
that platform yet, and building it here would take hours. I will run `nixpkgs-review` there
once the binary is available upstream and update this section with the result.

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
GitHub: https://github.com/NixOS/nixpkgs/pull/576868
base-commit: de595646db0814a59da3d68f7f7fe472fbe48f8e
