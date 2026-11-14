From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos: use a merged /usr layout
Date: Sat, 14 Nov 2026 17:51:42 +0000
Message-ID: <582670.rc4574946720@nixpkgs.nixlore.dev>
In-Reply-To: <582670.rc4540854190@nixpkgs.nixlore.dev>
References: <582670@nixpkgs.nixlore.dev> <582670.rc4540854190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582670#discussion_r4574946720
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -644,7 +649,11 @@ in
>          "${pkgs.bashNonInteractive}/bin"
>        ]
>        ++ jobScripts
> -      ++ [ unitEnv ]
> +      ++ [
> +        unitEnv
> +        # initrdBin packages may be referenced by store path
> +        initrdBinEnv

It actually preserves the old behaviour, without this the `systemd-initrd-swraid` test fails.

The reason is that before we had
```nix
 "/sbin".source = "${initrdBinEnv}/sbin";
```
added to the initrd, which made sure that the `${pkg}/sbin -> bin` symlinks from every package were also in the initrd nix store. But now we only add
```nix
  "/usr/bin".source = "${initrdBinEnv}/bin";
```
and `sbin` is just a symlink, so nothing adds the `${pkg}/sbin` symlinks from the packages in the `buildEnv` to the initrd anymore and any explicit `${pkg}/sbin` paths don't resolve anymore.
By adding the whole `buildEnv` explicitly here, we make sure that those store paths still end up in the initrd.
