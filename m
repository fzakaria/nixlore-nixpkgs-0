From: "v3rm1n0" <v3rm1n0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tdarr-node: bundled pnpm binary crashes after autoPatchelfHook, breaking plugin dependency installs
Date: Thu, 23 Jul 2026 11:36:41 +0000
Message-ID: <544841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544841
X-GitHub-Login: v3rm1n0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Describe the bug

`tdarr-node` bundles a standalone `pnpm` executable at `share/tdarr-node/runtime/pnpm`, built with Vercel's `pkg` tool (aself-contained binary that embeds its own JS payload/bootstrap preludeappended after the ELF image). Tdarr_Node shells out to this binary atruntime to install/update per-plugin npm dependencies. In the Nixpkgs build, `autoPatchelfHook` rewrites this binary's ELF interpreter (from `/lib64/ld-linux-x86-64.so.2` to the Nix store glibc path), which is longer and pads the file by exactly one page (4096 bytes: 65772207 vs. 65768111 bytes). `pkg`'s runtime locates its embedded payload via offsets computed relative to the original file layout, so this shift corrupts the lookup and the binary can no longer parse its own bootstrap script:

      pkg/prelude/bootstrap.js:1
      alloc

      SyntaxError: Invalid or unexpected token
          at new Script (node:vm:100:7)
          at readPrelude (node:internal/bootstrap/pkg:34:13)
          at node:internal/bootstrap/pkg:41:18
          at node:internal/bootstrap/pkg:48:4
          at node:internal/bootstrap/pkg:49:2
      Node.js v20.11.1

I confirmed the pristine (un-patched) `pnpm` binary extracted directly from Tdarr's upstream zip runs fine (`pnpm --version` → `10.24.0`), so this is a packaging-side regression introduced by Nixpkgs' ELF patching, not an upstream Tdarr bug.

At runtime this makes Tdarr_Node fail to install/update any plugin dependency whose required version doesn't match what's already bundled, e.g.:

      [Plugin deps] Version mismatch - import-fresh: installed=^4.0.0, required=3.3.1
      [Plugin deps] Failed to install import-fresh@3.3.1 (exit code: 1)

  ...which surfaces in the Tdarr UI as a failed transcode job:

      Worker log: [x]Plugin error! Error: Failed to install
      import-fresh@3.3.1 (exit code: 1)

The main `Tdarr_Node` process itself keeps running and other plugins that don't need a dependency install still work, so the service stays up, but any plugin needing a differently-pinned dependency will permanently fail every job.

Reproduced identically on both 2.81.01 (current nixpkgs version) and 2.84.01 (from #543302, not yet merged) — the bug is in the packaging, not the app version.

### Steps to reproduce

1. On x86_64-linux, build the package:
     `NIXPKGS_ALLOW_UNFREE=1 nix build nixpkgs#tdarr-node --impure`
2. Run the bundled pnpm directly:
     `./result/share/tdarr-node/runtime/pnpm --version`
     → crashes with the SyntaxError above.
3. For comparison, download the pristine upstream zip and extract the
     same binary without Nix touching it:
     `curl -LO https://storage.tdarr.io/versions/2.81.01/linux_x64/Tdarr_Node.zip`
     `unzip Tdarr_Node.zip runtime/pnpm && chmod +x runtime/pnpm`
     `./runtime/pnpm --version`
     → prints `10.24.0` successfully.
4. Diff file sizes/interpreters to see the patch:
     `readelf -l result/share/tdarr-node/runtime/pnpm | grep -A2 INTERP`
     vs.
     `readelf -l runtime/pnpm | grep -A2 INTERP`
     → store-patched copy is 4096 bytes larger with a rewritten INTERP.
5. In an actual `services.tdarr.nodes.<name>` deployment, assign a
     plugin whose dependency version differs from what's bundled (e.g.
     `Tdarr_Plugin_MC93_MigzImageRemoval`, which needs
     `import-fresh@3.3.1`) — the transcode job fails with "Plugin error!".

### Expected behaviour

The bundled `pnpm` binary should remain executable after packaging, so Tdarr_Node can install/update per-plugin npm dependencies as intended, matching upstream's behaviour when run outside Nix.

### Screenshots

_No response_

### Relevant log output
```console
pkg/prelude/bootstrap.js:1
  alloc

  SyntaxError: Invalid or unexpected token
      at new Script (node:vm:100:7)
      at readPrelude (node:internal/bootstrap/pkg:34:13)
      at node:internal/bootstrap/pkg:41:18
      at node:internal/bootstrap/pkg:48:4
      at node:internal/bootstrap/pkg:49:2
  Node.js v20.11.1

  [ERROR] Tdarr_Node - [Plugin deps] Failed to install import-fresh@3.3.1 (exit code: 1)
  [ERROR] Tdarr_Node - [Plugin deps] Command: ".../share/tdarr-node/runtime/pnpm" add import-fresh@3.3.1 --dir /var/lib/tdarr/nodes/<node>/assets/app/plugins
```
### Additional context

`pkg`-frozen executables are fragile to any post-build binary modification, since they rely on exact file-offset bookkeeping to find their appended payload. `autoPatchelfHook` has no per-file exclude option (only the all-or-nothing `dontAutoPatchelf`), so a fix likely needs a `postFixup` that either:
  - skips autoPatchelf specifically for `runtime/pnpm` and leaves it
    otherwise unexecuted directly (if Tdarr can be made to invoke it via
    an interpreter it already has, e.g. `${nodejs}/bin/node
    runtime/pnpm` if it's actually a valid JS payload under an
    unpatched interpreter), or
  - replaces `runtime/pnpm` outright with `${pkgs.pnpm}/bin/pnpm` from
    Nixpkgs at that path, since the wrapper scripts already put a
    correctly-linked `jellyfin-ffmpeg`/`handbrake` on PATH — swapping in
    a store-native `pnpm` binary instead of trying to preserve the
    vendored `pkg` executable would be the simplest fix.

Not confirmed whether `tdarr-server` ships/uses a similarly-built binary; this report only covers `tdarr-node`, which I could reproduce directly. This currently blocks any Tdarr Node plugin (community or custom) that pins a dependency version different from what's bundled in the release zip.

This investigation (log analysis, root-cause tracing, and the reproduction steps in this report) was carried out with AI assistance (Claude Code, Anthropic) and reviewed by me before submission.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3-zen2, NixOS, 26.11 (Zokor), 26.11.20260718.61b7c44`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/5ss63g892hsya5am44wq70a6ib7srya6-d1qrs4cfnhmkhkripp32pyn64c8ldjzq-source`

### Notify maintainers

@Mistyttm

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544841
