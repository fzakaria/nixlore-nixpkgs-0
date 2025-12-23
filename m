From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/btrfs: use blake2b instead of blake2b_generic for kernel 6.19+
Date: Tue, 23 Dec 2025 05:51:06 +0000
Message-ID: <473428.c3685215448@nixpkgs.nixlore.dev>
In-Reply-To: <473428@nixpkgs.nixlore.dev>
References: <473428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473428#issuecomment-3685215448
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a feeling this is going to happen to `xxhash_generic` next time... So I did even more digging than last time.

What do they expect to refer to the modules as? I checked `fs/btrfs/fs.c` and dug around I think it means the three module names are `crc32c`, `xxhash64`, `sha256`, `blake2b-256`. So maybe we should use that.

https://github.com/torvalds/linux/blob/8f0b4cce4481fb22653697cced8d0d04027cb1e8/fs/btrfs/fs.c#L8-L18

(Technically, those would be loaded with a `crypto-` prefix internally, but from userspace we are expected to refer to them without the prefix)

Oh... well according to softdeps that's also the right thing to use here:

https://github.com/torvalds/linux/blob/8f0b4cce4481fb22653697cced8d0d04027cb1e8/fs/btrfs/super.c#L2705-L2708

```console
$ modinfo btrfs
[...]
softdep:        pre: blake2b-256
softdep:        pre: sha256
softdep:        pre: xxhash64
softdep:        pre: crc32c
[...]
```

So for 6.19, the list should be `crc32c` `xxhash64` `sha256` `blake2b-256`.

This isn't *exactly* over, but in 6.20 we'll probably get https://lore.kernel.org/all/20251018043106.375964-11-ebiggers@kernel.org/, which makes `btrfs` hard-depend on the crypto modules, making this list obsolete, but at least not harmful.

TL;DR:

```nix
      # The canonical names of these modules are not very stable, so use the algorithm names that the btrfs module expects.
      # See: https://github.com/torvalds/linux/blob/v6.19-rc1/fs/btrfs/super.c#L2705-L2708
      boot.initrd.availableKernelModules = [
        "crc32c"
      ]
      ++ optionals (config.boot.kernelPackages.kernel.kernelAtLeast "5.5") [
        "xxhash64"
        "sha256" # Should be baked into our kernel, just to be sure
        "blake2b-256"
      ];
```
