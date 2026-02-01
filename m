From: "Keksgesicht" <Keksgesicht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/make-btrfs-fs: replace fakeroot with unshare
Date: Sun, 01 Feb 2026 17:58:37 +0000
Message-ID: <434122.c3831615048@nixpkgs.nixlore.dev>
In-Reply-To: <434122@nixpkgs.nixlore.dev>
References: <434122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434122#issuecomment-3831615048
X-GitHub-Login: Keksgesicht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For #450774 I did this for an `sdImage` with `aarch64-linux`. Integrating your commit results in `unshare failed: Invalid argument`. Does `qemu-aarch64` lack support for the user namespace? Or is my problem somewhere else?

```
btrfs-fs.img> +++ mkdir -p ./files
btrfs-fs.img> +++ mkdir -p ./files/boot
btrfs-fs.img> +++ /nix/store/725y6cp3ishpswqq566k2280sd2lf4ra-extlinux-conf-builder.sh -g 20 -t 5 -c /nix/store/kf544iwr4slh8liz5g0crflm1wp8zxfg-nixos-system-cookiepi-sd-card-25.11.20260201.dirty -d ./files/boot
btrfs-fs.img> /nix/store/725y6cp3ishpswqq566k2280sd2lf4ra-extlinux-conf-builder.sh: line 145: cd: /nix/var/nix/profiles: No such file or directory
btrfs-fs.img> +++ mkdir -p ./rootImage/nix/store
btrfs-fs.img> +++ xargs -I % cp -a --reflink=auto % -t ./rootImage/nix/store/
btrfs-fs.img> +++ GLOBIGNORE=.:..
btrfs-fs.img> +++ shopt -u dotglob
btrfs-fs.img> +++ for f in ./files/*
btrfs-fs.img> +++ cp -a --reflink=auto -t ./rootImage/ ./files/boot
btrfs-fs.img> +++ mkdir -p ./rootImage/root
btrfs-fs.img> +++ cp /nix/store/3vqrhnxyvk19b7qw50zh4l30z077xkxw-closure-info/registration ./rootImage/root/nix-path-registration
btrfs-fs.img> +++ touch /nix/store/05jfs4266az0yxnryzkcqq1331nwasi8-btrfs-fs.img
btrfs-fs.img> +++ mkdir -p ./rootImage/boot ./rootImage/etc ./rootImage/home ./rootImage/mnt-array ./rootImage/nix ./rootImage/root ./rootImage/var
btrfs-fs.img> +++ faketime -f '1970-01-01 00:00:01' unshare --map-root-user mkfs.btrfs -L NIXOS_SD -U aa26e441-701e-478f-95f5-8c23ddeb4049 -r ./rootImage --shrink /nix/store/05jfs4266az0yxnryzkcqq1331nwasi8-btrfs-fs.img --subvol boot --subvol etc --subvol home --subvol mnt-array --subvol nix --subvol root --subvol var --compress zstd:3
btrfs-fs.img> unshare: unshare failed: Invalid argument
btrfs-fs.img> + exitHandler
btrfs-fs.img> + exitCode=1
btrfs-fs.img> + set +e
btrfs-fs.img> + '[' -n '' ']'
btrfs-fs.img> + ((  1 != 0  ))
btrfs-fs.img> + runHook failureHook
btrfs-fs.img> + local hookName=failureHook
btrfs-fs.img> + shift
btrfs-fs.img> + local 'hooksSlice=failureHooks[@]'
btrfs-fs.img> + local hook
btrfs-fs.img> + for hook in "_callImplicitHook 0 $hookName" ${!hooksSlice+"${!hooksSlice}"}
btrfs-fs.img> + _logHook failureHook '_callImplicitHook 0 failureHook'
btrfs-fs.img> + [[ -z 2 ]]
btrfs-fs.img> + local hookKind=failureHook
btrfs-fs.img> + local 'hookExpr=_callImplicitHook 0 failureHook'
btrfs-fs.img> + shift 2
btrfs-fs.img> + declare -F '_callImplicitHook 0 failureHook'
btrfs-fs.img> + type -p '_callImplicitHook 0 failureHook'
btrfs-fs.img> + [[ _callImplicitHook 0 failureHook != _callImplicitHook* ]]
btrfs-fs.img> + _eval '_callImplicitHook 0 failureHook'
btrfs-fs.img> + declare -F '_callImplicitHook 0 failureHook'
btrfs-fs.img> + eval '_callImplicitHook 0 failureHook'
btrfs-fs.img> ++ _callImplicitHook 0 failureHook
btrfs-fs.img> ++ local def=0
btrfs-fs.img> ++ local hookName=failureHook
btrfs-fs.img> ++ declare -F failureHook
btrfs-fs.img> ++ type -p failureHook
btrfs-fs.img> ++ '[' -n '' ']'
btrfs-fs.img> ++ return 0
btrfs-fs.img> + return 0
btrfs-fs.img> + '[' -n '' ']'
btrfs-fs.img> + return 1
```
