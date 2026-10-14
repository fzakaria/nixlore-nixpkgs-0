From: "yajo" <yajo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: add services.btrfs.autoReclaim option
Date: Wed, 14 Oct 2026 10:53:57 +0000
Message-ID: <527555.c6166727384@nixpkgs.nixlore.dev>
In-Reply-To: <527555@nixpkgs.nixlore.dev>
References: <527555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527555#issuecomment-6166727384
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the thorough review, @1sixth! All three comments are addressed in the rewrite (a7d2ea67c936):

1. **Wording fixed** — right, the kernel relocates block groups whose usage falls *below* the threshold (`should_reclaim_block_group()` semantics). The option descriptions say exactly that now.

2. **udev → systemd-tmpfiles** — confirmed here too: the `/sys/fs/btrfs/<UUID>` entries carry no `SUBSYSTEM`, so the udev rule could never fire. Replaced with `systemd.tmpfiles.rules` `w` rules with globs, applied at boot and re-applied on every rebuild switch through `systemd-tmpfiles-resetup`. The `enable` description documents that filesystems mounted after boot are configured on the next boot.

3. **`dynamic_reclaim` support** — added `services.btrfs.autoReclaim.dynamicReclaim`; it is enabled by default on kernels ≥ 6.11 (the kernel computes the threshold from space pressure) and otherwise falls back to the fixed static thresholds. Since the kernel rejects threshold writes while the dynamic flag is on, `dynamic_reclaim` is written unconditionally (so toggling the option off takes effect without a reboot), an assertion rejects combining it with explicit thresholds, and a warning fires when the module would have no effect at all (dynamic unavailable and no thresholds set).

Also added a NixOS VM test (nixos/tests/btrfs-autoReclaim.nix) covering the mounts/tmpfiles ordering, both modes across all filesystems, and live switching without a reboot. Passing locally and with KVM.

Assisted-by: Goose + GLM 5.3 Flash
