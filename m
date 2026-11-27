From: "mtul0729" <mtul0729@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] feishu: 7.66.11 -> 7.72.23
Date: Fri, 27 Nov 2026 09:26:58 +0000
Message-ID: <594038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594038
X-GitHub-Login: mtul0729
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updates the Feishu desktop client from 7.66.11 to 7.72.23 for both
x86_64-linux and aarch64-linux.

7.72.23 no longer ships the bundled Vulcan browser
(`opt/bytedance/feishu/vulcan/vulcan`), which makes the unconditional
`wrapProgram` in `installPhase` fail with:
```
Cannot wrap '.../opt/bytedance/feishu/vulcan/vulcan' because it does not exist
```
Only the main `feishu` executable is wrapped now, since Vulcan is no longer
part of the package. Also replace the deprecated `substituteInPlace --replace`
with `--replace-fail`.

The automated updater has not produced a PR for 7.72.23: every run since
2026-08-23 rewrites the version and both hashes correctly, then fails to build
at this wrapper step (<https://nixpkgs-update-logs.nixos.org/feishu/>). Its
2026-08-14 run failed earlier, in `update-source-version`.

Upstream download page: https://www.feishu.cn/download

Prepared with Codex CLI 0.171.0 (model deepseek-v4.1-flash); reviewed by the
submitter before submission.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR, on both platforms (see the
        `nixpkgs-review-gha` comment). See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/594038
base-commit: 724c54227948e1eeff4ac2185a7a0c5414366b46
