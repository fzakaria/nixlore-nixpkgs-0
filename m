From: "merrkry" <merrkry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/etc: avoid copying up existing file bind mount targets
Date: Tue, 20 Oct 2026 09:52:07 +0000
Message-ID: <576316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576316
X-GitHub-Login: merrkry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

During a mutable `/etc` overlay switch, activation calls `touch` on file bind mount targets even when they already exist in the new lower layer ([code](https://github.com/NixOS/nixpkgs/blob/aa016d6dc7bc0d091a7cdb564aca4ff555ac0c85/nixos/modules/system/etc/etc.nix#L331-L342)).

The `touch` results in a timestamp update, which triggers [overlayfs copy-up](https://docs.kernel.org/filesystems/overlayfs.html#non-directories). The copied-up file persists in the upperdir with an [origin handle](https://docs.kernel.org/filesystems/overlayfs.html#changes-to-underlying-filesystems) that refers to that generation's lower inode.

We should create the target only when it is missing to avoid this unnecessary copy-up ([updated code](https://github.com/NixOS/nixpkgs/blob/5d8ce5dced912f5f8e1fd85f99b6e15b8a7b4d40/nixos/modules/system/etc/etc.nix#L336-L341)).

The [regression test](https://github.com/NixOS/nixpkgs/blob/5d8ce5dced912f5f8e1fd85f99b6e15b8a7b4d40/nixos/tests/activation/etc-overlay-mutable.nix#L125-L151) declares an empty regular file in the base configuration, so the lowerdir provides it in all three generations. It bind-mounts a regular file containing `preserved` over `/etc/declared-filemount`.

On switch, `-f "$mountPoint"` sees the regular bind-mounted source and returns true. Before transferring that mount, the old code touches `$tmpMountPoint`, which still exposes the empty file from the new lowerdir. This creates the unwanted upperdir copy.

After each of two generation switches, the test checks:

- Reading `/etc/declared-filemount` returns `preserved`, confirming that the bind mount was transferred.
- `/.rw-etc/upper/declared-filemount` does not exist, confirming that activation did not copy up the lowerdir placeholder.

The first switch is enough to reproduce the bug; the second checks the same properties along the existing test's next switch. The original file-mount case binds `/dev/null`, a character device. Its `-f` check returns false, so it skips the `touch` branch and does not cover this bug.

Related to #533343 ([mount-point handling](https://github.com/NixOS/nixpkgs/blob/c980646af0373717df9c3e1087cf4f30b2589e49/pkgs/by-name/ni/nixos-init/src/etc_overlay.rs#L435-L450)) and #437424. This fix is a small change and can be applied independently of the overlay switch rewrite.

Validation on x86_64-linux:

- Without the fix, the new assertion fails after the first switch because the target exists in the upperdir.
- With the fix, the full mutable overlay VM test passes, including both switches and reboot.
- `nixfmt --check` on both changed files and `git diff --check` pass.
```console
nix-build nixos/release.nix -A tests.activation-etc-overlay-mutable.x86_64-linux --no-out-link --max-jobs 2 --cores 2
```
AI disclosure: Codex with OpenAI GPT-6.1-Sol assisted with the code, regression test, commit message, and PR description. Validation used the NixOS VM test framework and nixfmt.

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
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/576316
base-commit: 8819640cd4c3a2f147f176e091ed074e802b3fc1
