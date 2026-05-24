From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kernel: 6.18 + PREEMPT_RT produces $out/vmlinuz instead of $out/bzImage
Date: Sun, 24 May 2026 14:09:15 +0000
Message-ID: <521113.c4528968962@nixpkgs.nixlore.dev>
In-Reply-To: <521113@nixpkgs.nixlore.dev>
References: <521113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521113#issuecomment-4528968962
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed fixed on `nixos-unstable` at commit `29916453413845e54a65b8a1cf996842300cd299` (2026-05-23), which ships linux 6.18.32.

Re-ran the original repro from the issue body unchanged. All three matrix cases now produce `$out/bzImage`:

| label | kernel | RT | image |
|---|---|---|---|
| 6.18 + RT (was FAILING) | 6.18.32 | yes | bzImage ✓ |
| 6.18 plain | 6.18.32 | no  | bzImage ✓ |
| 6.12 + RT | 6.12.90 | yes | bzImage ✓ |

The 6.18 + RT config still has `CONFIG_PREEMPT_RT=y` and `CONFIG_PREEMPT_DYNAMIC=y` set together (the combination flagged in the issue as the likely trigger), so the kconfig behavior didn't change — only the install path did.

I diffed `pkgs/os-specific/linux/kernel/` between the bad rev (`d233902339c02a9c334e7e593de68855ad26c4cb`, 6.18.31) and current master:

- `build.nix` (contains the `installkernel` shim setup in `preInstall`): byte-identical
- `generate-config.pl` (handles `ignoreConfigErrors`): byte-identical
- `common-flags.nix`, `mainline.nix`, `patches.nix`: byte-identical
- `common-config.nix`: only unrelated `PCIEAER` additions
- `generic.nix`: refactor of the `configfile` derivation, no semantic change to error handling

So there's no nixpkgs-side fix — this resolved in the upstream 6.18.31 → 6.18.32 stable bump, presumably a change to `arch/x86/boot/install.sh` or the `installkernel` Makefile target that lets the nixpkgs shim be picked up again under this kconfig combination. Anyone still seeing the symptom on a pin ≤ 6.18.31 should bump to ≥ 6.18.32.

Closing.
