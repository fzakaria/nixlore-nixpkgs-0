From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linyaps: fix sandboxed apps failing to start after system update
Date: Sat, 12 Sep 2026 03:07:53 +0000
Message-ID: <562460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562460
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


`fix-host-path.patch` does two things: it bind-mounts
`/run/current-system/sw/lib/locale` and `/run/current-system/sw/share/{X11/fonts,icons,themes}`
to `/usr/lib/locale` and `/usr/share/{fonts,icons,themes}` inside the sandbox,
and it resolves every `/nix/store/<hash>` symlink target reachable from those
`share` trees, bind-mounting each entry at the same path inside the sandbox.
Those per-path mount destinations are generation-dependent: whenever a system
update changes any of those store paths, ll-box (running as the invoking user)
has to `mkdirat()` the new mount points inside the persistent overlay cache
layer owned by the `deepin-linglong` daemon user (mode 0755), which fails with
`EACCES` and leaves the container unstartable until the overlay cache is
manually removed (#561856).

The cache layer and its initial mount-point directories (including
`/nix/store` itself) are materialized once, when the daemon first builds the
container's overlay cache — which is why the very same app works right after
installation and only breaks after an update. Only mount points missing from
the cache, i.e. paths introduced by later system updates, are left for ll-box
to create.

This patch keeps the `sw/share/… → /usr/share/…` destination mappings
unchanged and replaces the per-path store mounts with a single read-only bind
of the host `/nix/store` at `/nix/store` inside the sandbox — a destination
that already exists in the cache regardless of the system generation.

- The mount set no longer depends on the current system generation, so a store
  path change can never require a new mount point; containers whose cache is
  already in the stale state recover without manual cleanup.
- The symlink walk at container-config build time goes away.
- This is not a sandbox boundary change: upstream `ContainerCfgBuilder::bindHostRoot`
  already rbinds the host `/` read-only at `/run/host/rootfs`, and `/nix/store`
  is readable by every user on the host.
- Nothing that exists behind `/nix/store` in the sandbox is shadowed: the
  sandbox rootfs (deepin runtime) ships no `/nix` of its own — the only thing
  behind that path was the per-path mount set created by the previous version
  of this patch.

Resolves #561856.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

## Testing done

The patch is developed and functionally tested against linyaps 1.14.0
(nixpkgs `de0ba0a8`); `container_cfg_builder.cpp` is unchanged between 1.14.0
and 1.14.1, and the patch also builds on current master (nixpkgs `8415b0a8`,
linyaps 1.14.1), where a container smoke test (base container start, full
`/nix/store` visibility, CJK font matching) also passes. Details below are
from the 1.14.0 runs.

On NixOS unstable, with `pkgs.linyaps` rebuilt with only this patch changed:

1. Reproduced the failure mode from the issue. For a stopped `org.deepin.base`
   container with a populated persistent cache, renamed one entry in its cache
   layer:
   `sudo mv /var/lib/linglong/cache/<layer-commit>/<container-id>/overlay/upperdir/nix/store/<hash>-X11-fonts{,.old-simulate-update}`
   (simulating a store path that changed after the cache was written). The
   unpatched `ll-cli run org.deepin.base` then fails with
   `mkdirat(…/rootfs/nix/store, "<hash>-X11-fonts") = -1 EACCES` (strace) and
   exits with `retval=65280` (exit status 255), matching the evidence in #561856.
2. With the patched `ll-cli`, the same container (cache still in the stale
   state) starts fine: `/nix/store` is fully visible inside the sandbox and
   fonts still resolve through the existing `/usr/share/fonts` mapping
   (`fc-match "sans-serif:lang=zh-cn"` → Noto Sans CJK SC).
3. Installed GUI apps (WeChat, WeMeet) launch and run normally with the patched
   `ll-cli`, including CJK input via the existing fcitx5 environment
   passthrough (with their overlay caches intact — healthy caches also start
   with the unpatched build, so this item is a regression check of the new
   mount scheme; stale-cache recovery was only verified for `org.deepin.base`). The
   patched build is now deployed as the daily linyaps on my machine
   (dogfood via a local overlay), and installed apps keep working across
   reboots.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage
[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md

---

**Disclosure:** the patch and this PR description were drafted with an LLM
assistant; the testing steps above were executed on the affected machine and
the strace results are quoted from those runs. I have reviewed the change and
can answer questions about it.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/562460
base-commit: f496248152e1ad8c61b59a6739cc499b447168e4
