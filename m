From: "sxhsxy" <sxhsxy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] deepseek-harness: put bubblewrap on the wrapper PATH
Date: Mon, 09 Nov 2026 08:59:41 +0000
Message-ID: <585319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585319
X-GitHub-Login: sxhsxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# PR: deepseek-harness: put bubblewrap on the wrapper PATH

Base branch: `master`
Title: `deepseek-harness: put bubblewrap on the wrapper PATH`
Fixes: #575476

---

## Summary

（Linux only — macOS uses its Seatbelt runner）
The source-built `deepseek-harness` has no usable Linux sandbox runner, so under the
shipped `workspace-write` permission preset every `bash` call aborts with
`SANDBOX_UNAVAILABLE` before spawning a process. Users are pushed to
`danger-full-access` (fully unconfined) to get anything done.

This adds `bubblewrap` to the wrapper `PATH`, which makes the first rung of dsh's Linux
runner chain probe cleanly.

## Root cause

`packages/sandbox/sandbox-local/src/index.ts` defines the Linux chain as
`['bwrap', 'landlock']` and probes it functionally, first hit wins:

1. `bwrap --ro-bind / / --dev /dev --unshare-pid --proc /proc --die-with-parent -- true`
2. `landlock-run --probe`

Neither can succeed in this build:

- **No `bwrap`**: the wrapper PATH is `--prefix PATH : ${makeBinPath [ pnpm_11 ]}`, so the
  only `bwrap` reachable is the caller's, which is absent on a stock NixOS host.
- **No Landlock launcher**: `native/system/packages/*/bin/` is gitignored (it reaches users
  only through the npm platform tarballs), and `build:native-system` is
  `tsx native/system/scripts/build.ts --host-addon-only`, which skips the `static-musl`
  `bin/landlock-run`. `result/libexec/dsh/native/system/packages/linux-x64/bin/` therefore
  contains only `glibc/system.node`.

With both rungs unusable the seam fails closed, by design.

## Change

Two lines: take `bubblewrap` as an argument, and append it to the wrapper PATH.
```nix
--prefix PATH : ${lib.makeBinPath [ pnpm_11 bubblewrap ]}
```
`bubblewrap` is a runtime tool only; it is not needed at build time. Because the PATH is
baked into the wrapper, this also works when `dsh` is launched from a desktop entry or a
systemd unit, where the caller's PATH would not contain a user-profile `bwrap`.

## Testing

Build and check that the wrapper resolves bwrap without any ambient PATH entry:
```console
$ nix-build . -A deepseek-harness --no-out-link
$ result/bin/dsh --profile web --no-open --port 0
```
Then, in the web UI, run any shell command under the default permission preset: the `bash`
tool result should be a real result instead of `SANDBOX_UNAVAILABLE`.

The underlying probe can be checked directly:
```console
$ bwrap --ro-bind / / --dev /dev --unshare-pid --proc /proc --die-with-parent -- true
$ echo $?
0
```
Note that this needs unprivileged user namespaces, which upstream Linux allows by default;
a host that restricts them (`user.max_user_namespaces=0`, namespace restrictions on the
unit) will still fall through to the (absent) Landlock rung. That is
why installing the Landlock launcher as well is worth a follow-up — the launcher is a
static musl binary available in
`@deepseek-ai/node-addon-system-<platform>-<arch>` and works without user namespaces, but
building it here would pull in a musl toolchain, so it is out of scope for this fix.

## Disclosure

This contribution was prepared with DeepSeek Harness (deepseek-v4.1-flash) assistance; the
root-cause analysis, patch and this description were produced with it and reviewed by the
submitter before submission. The commit carries the required `Assisted-by:` trailer.

---

## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR.
- [ ] Tested basic functionality of all binary files (`./result/bin/`): `dsh --version`,
      plus a real `bash` tool call through the web UI.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [ ] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[lib/tests]: https://github.com/NixOS/nixpkgs/tree/master/lib/tests
[pkgs/test]: https://github.com/NixOS/nixpkgs/tree/master/pkgs/test
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---
GitHub: https://github.com/NixOS/nixpkgs/pull/585319
base-commit: 77c5040bbb7b111fdf21103cf32c331e4f41fdfa
