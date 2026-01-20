From: "jkyl" <jkyl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] make-disk-image: only chmod TMPDIR if permissions are insufficient
Date: Tue, 20 Jan 2026 02:56:18 +0000
Message-ID: <481840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481840
X-GitHub-Login: jkyl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

The unconditional `chmod 755 "$TMPDIR"` in `make-disk-image.nix` fails in build environments where TMPDIR is not owned by the build user, even when permissions are already sufficient (e.g., 777).

This occurs in [Determinate Nix's native linux builder](https://github.com/DeterminateSystems/nix-installer) on macOS, where `/build` is owned by root but builds run as `nixbld`. Since only a file's owner can chmod it, the build fails with `EPERM` despite 777 permissions already satisfying the `o+rx` requirement.

### Context

- **[PR #90431](https://github.com/NixOS/nixpkgs/pull/90431)** (June 2020): Added a permission check to `nixos-install` requiring `o+rx` on the mount point and all parent directories ([`nixos-install.sh:114-123`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ni/nixos-install/nixos-install.sh#L114-L123))
- **[Commit 8d05772](https://github.com/NixOS/nixpkgs/commit/8d05772134f17180fb2711d0660702dae2a67313)** (July 2020): Added `chmod 755 "$TMPDIR"` to `make-disk-image.nix` as a quick fix to unblock the nixos-unstable channel

The original fix assumed the build user owns TMPDIR, which isn't true in all build environments.

### Fix

Check if permissions already satisfy `o+rx` before attempting chmod, using the same logic as `nixos-install.sh`:

```bash
tmpdir_mode=\$(stat -c '%a' "\$TMPDIR")
if [[ "\${tmpdir_mode: -1}" -lt 5 ]]; then
  chmod 755 "\$TMPDIR"
fi
```

This preserves the original fix for environments where chmod is needed, while avoiding the failure in environments where TMPDIR is already world-accessible but not owned by the build user.

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux (via Determinate Nix native linux builder on aarch64-darwin)
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests] (requires Linux; tested via actual disk image build instead)
  - [ ] [Package tests] at \`passthru.tests\`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran \`nixpkgs-review\` on this PR. (Not applicable: \`make-disk-image.nix\` is not a package with reverse dependencies detectable by nixpkgs-review)
- [x] Tested basic functionality of all binary files, usually in \`./result/bin/\`. (Tested by successfully building a disk image)
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/481840
base-commit: ed142ab1b3a092c4d149245d0c4126a5d7ea00b0
