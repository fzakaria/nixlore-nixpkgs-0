From: "lucasshiva" <lucasshiva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntfs3g: unable to mount with kernel ntfs driver
Date: Mon, 06 Jul 2026 20:17:25 +0000
Message-ID: <534620.c4897238583@nixpkgs.nixlore.dev>
In-Reply-To: <534620@nixpkgs.nixlore.dev>
References: <534620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/534620#issuecomment-4897238583
X-GitHub-Login: lucasshiva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bentenjamin 

The problem is that `ntfs3g` automatically adds a `mount.ntfs` helper, so when you run `mount -t ntfs`, it targets the old `ntfs-3g` driver. Via mount, you can use the `--internal-only` flag to bypass helpers:

```sh
mount -i -t ntfs /dev/sda1 /home/username/Mount/testdrive
```

In Dolphin, the new driver is shown as `ntfs` under properties, while `ntfs3g` is shown as `fuseblk`. 

As for Nix, I was able to get it working with the following:

```nix
# It seems like we don't need to enable the "ntfs" module for the new driver. Needs more testing.
# boot.kernelModules = [ "ntfs" ];

# Ensure we're not adding `ntfs-3g` by enabling "ntfs";
boot.supportedFilesystems = lib.mkForce [
  "btrfs"
  "ext4"
];

# Disable older ntfs modules. You can still call them manually.
boot.blacklistedKernelModules = [
  "ntfs3" # fast but always buggy
  "ntfs-3g" # slow but super reliable
];

# Userspace utilities for the new ntfs driver.
environment.systemPackages = [ pkgs.ntfsprogs-plus ];

# Ensures Dolphin (and maybe other file managers) auto mounts NTFS drives with the new in-kernel driver.
services.udisks2 = {
  enable = true;
  settings = {
    "udisks2.conf" = {
      defaults = {
        encryption = "luks2";
        ntfs_driver = "ntfs"; # new driver.
      };
      udisks2 = {
        modules = [
          "*"
        ];
        modules_load_preference = "ondemand";
      };
    };
  };
};

# If needed, we can patch the kernel to enable the module.
# boot.kernelPatches = [
#   {
#     name = "enable-new-ntfs-driver";
#     patch = null; # No source code patch needed, only a config change
#     structuredExtraConfig = with lib.kernel; {
#       NTFS_FS = module; # This sets CONFIG_NTFS_FS=m
#     };
#   }
# ];
```

I had patched the kernel before figuring out how everything worked, so I don't really know if patching is required or not. You can check whether the module is enabled or not by running `zcat /proc/config.gz | grep NTFS`:

```sh
> zcat /proc/config.gz | grep NTFS
CONFIG_NTFS_FS=m
CONFIG_NTFS3_FS=m
...
```

With the settings above, I was able to mount my system with `ntfs`, but it also works when I mount something via Dolphin. For reference, I'm doing this:

```nix
fileSystems."/mnt/data" = {
  device = "/dev/disk/by-uuid/47BE680932B24776";
  fsType = "ntfs"; # `ntfs` is the new driver available starting from kernel 7.1
  options = [
    "nofail"
    "uid=1000"
    "gid=1000"
    "rw"
  ];
};
```

And Dolphin confirms this as `ntfs` instead of `ntfs3` or `fuseblk`. I also did some benchmarks with `kdiskmark` and the `ntfs` driver speeds are very similar to the `ntfs3` driver, so at very least it's not defaulting to the old `ntfs3g` driver, since that one is 2-3x slower.
