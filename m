From: "sheeeng" <sheeeng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opencode: bundled Windows executables in `node_modules` cause nondeterministic fixed-output hash failures
Date: Wed, 05 Aug 2026 11:25:31 +0000
Message-ID: <549496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549496
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

## Steps to Reproduce

1. Use a macOS host with an organization-managed security endpoint agent, where
   local exclusions and tamper protection are enforced by policy and cannot be
   changed.
2. Build `opencode` so the `node_modules` fixed-output derivation is built from
   source rather than fetched from the binary cache:

   ```sh
   nix build nixpkgs#opencode.node_modules --rebuild
   ```

3. While the install phase copies `node_modules` into `$out`, the agent holds a
   read lock on one or more bundled `win/*/7za.exe` files, so the copy omits
   them and the output fails its fixed-output hash check. Because the omitted
   set depends on scan timing, the `got:` hash differs between attempts.

The failure is nondeterministic, so it does not occur on every build, but it
recurs whenever the security endpoint agent touches the store path or the copy.

### Can Hydra reproduce this build failure?

No, Hydra cannot reproduce this build failure.

### Link to Hydra build job

_No response_

### Relevant log output

```console
## Relevant Log Output

Copy phase, where the agent blocks reading the bundled Windows executables:


opencode-node_modules> cp: cannot open './node_modules/.bun/7zip-bin@5.2.0/node_modules/7zip-bin/win/x64/7za.exe' for reading: Operation not permitted
opencode-node_modules> cp: cannot open './node_modules/.bun/7zip-bin@5.2.0/node_modules/7zip-bin/win/ia32/7za.exe' for reading: Operation not permitted


Resulting fixed-output hash mismatch that fails the build (opencode 1.18.11):


error: hash mismatch in fixed-output derivation '/nix/store/k51kgvp3g8jbjyx2a1dm64jpxcr22gaf-opencode-node_modules-1.18.11.drv':
         specified: sha256-ogNJ2vB5qodYKTz+qZ/nKFtsVa3MzrJHwwGpCECIHEo=
            got:    sha256-m8t5gZ1d8BSfTz/dbG3CV3yKZ5dnKT+fLOmzV4iJG6o=
error: Cannot build '/nix/store/3k2dik3kv901sqi13ywynlnkwjfcv8kh-opencode-1.18.11.drv'.
       Reason: 1 dependency failed.
```

### Additional context

The `opencode` package builds its dependencies in a fixed-output derivation
(`node_modules`) with `bun install --cpu="*" --os="*"`, which deliberately
fetches every platform variant of each dependency. The resulting output
therefore contains a set of Windows executables that are never used, because
`meta.platforms` lists only Linux and Darwin:

```
node_modules/.bun/7zip-bin@5.2.0/node_modules/7zip-bin/win/{x64,ia32,arm64}/7za.exe
node_modules/.bun/@esbuild+win32-{arm64,x64}@*/node_modules/@esbuild/win32-*/esbuild.exe
node_modules/.bun/@oxlint-tsgolint+win32-{arm64,x64}@*/node_modules/@oxlint-tsgolint/win32-*/tsgolint.exe
node_modules/.bun/@turbo+windows-{arm64,64}@*/node_modules/@turbo/windows-*/bin/turbo.exe
node_modules/.bun/sst-win32-x64@*/node_modules/sst-win32-x64/bin/sst.exe
node_modules/.bun/@typescript+native-preview-win32-x64@*/node_modules/@typescript/native-preview-win32-x64/lib/tsgo.exe
node_modules/.bun/clipboardy@4.0.0/node_modules/clipboardy/fallbacks/windows/clipboard_{i686,x86_64}.exe
```

On a managed macOS host running a security endpoint agent, two failures follow.

1. The security endpoint agent's vulnerability management flags the bundled
   `7za.exe`, which is an old 7-Zip build with known CVEs, and quarantines it
   once it lands in the store path. That invalidates the fixed-output path and
   forces a rebuild.

2. During the rebuild, the security endpoint agent intermittently holds a
   read lock on one or more of the Windows `.exe` files while the install
   phase runs `find . -type d -name node_modules -exec cp -R --parents {}
   $out \;`. The copy then fails to read that file (`cp: cannot open
   '.../7za.exe' for reading: Operation not permitted`) and omits it. Because
   the timing is nondeterministic, the set of omitted files varies between
   builds, so the output hashes to a different value each time and the
   fixed-output hash check fails. This cascades to `opencode` itself and every
   downstream consumer.

## Expected Behavior

The `node_modules` output should not contain Windows executables, since the
package targets only Linux and Darwin. Removing them makes the output
reproducible regardless of the security endpoint agent's scan timing and removes
the vulnerable `7za.exe` that triggers the quarantine.

## Proposed Fix

Delete bundled Windows executables in the `node_modules` build before the output
is hashed. This is host-platform-independent: the removed set is identical on
every builder, so the derivation keeps its single `outputHash` (recomputed once)
and no per-platform hashes are introduced. A patch is attached in the
accompanying pull request.

An alternative, longer-term home for this cleanup is the opencode repository's
own normalize scripts (`nix/scripts/normalize-bun-binaries.ts`), which already
canonicalize `node_modules` during the same build.

## Why Not Restrict `--os`?

The obvious alternative is to narrow the install to Linux and Darwin instead of
`--os="*"`, so the Windows binaries are never fetched. That does not remove the
file that causes the failure.

Bun's `--os` and `--cpu` filters only affect packages that declare an `os` or
`cpu` field, or that are pulled in as platform-scoped optional dependencies. The
dependency tree contains two kinds of package:

| Package | Declares `os` | Ships | `--os` filters it |
| --- | --- | --- | --- |
| `@esbuild/win32-x64` | `os: ["win32"]`, `cpu: ["x64"]` | one platform | yes |
| `7zip-bin@5.2.0` | none | `win/`, `mac/`, `linux/` in one tarball | no |
| `clipboardy@4.0.0` | none | `windows/`, `linux/` fallbacks in one tarball | no |

`7zip-bin` has no `os` field and bundles every platform's binaries inside a
single package, so `bun install` always unpacks `win/{x64,ia32,arm64}/7za.exe`
regardless of `--os`. That `7za.exe` is exactly the flagged file. `clipboardy`
behaves the same way for its Windows fallback executables. Restricting `--os`
would drop only the platform-scoped packages (`@esbuild/win32-*`,
`@oxlint-tsgolint/win32-*`, `@turbo/windows-*`, `sst-win32-x64`,
`@typescript/native-preview-win32-x64`) and leave the vulnerable `7za.exe` in
place.

`--os="*"` also keeps the output identical on every builder, which is what lets
the derivation use a single `outputHash`. Pinning `--os` to specific systems
risks reintroducing per-platform hashes. Deleting the executables after install
is host-platform-independent, so it both preserves the single hash and reaches
inside the packages that bundle all platforms in one tarball.

## Notes

- The Windows binaries are never executed on the supported platforms, so
  removing them has no runtime effect.

### System metadata

```console
$ nix-shell --packages nix-info --run "nix-info --markdown"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Determinate Nix 3.21.5) 2.34.8`
 - nixpkgs: `/nix/store/aiapnjc6w07cz0jxy8s3j8cg1vfh1k8b-source`
```

### Notify maintainers

@delafthi
@DuskyElf
@graham33

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/549496
