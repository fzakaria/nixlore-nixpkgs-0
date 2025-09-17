From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-init: init at 0.1.0
Date: Wed, 17 Sep 2025 20:26:50 +0000
Message-ID: <433154.rc2356693265@nixpkgs.nixlore.dev>
In-Reply-To: <433154.patch.3c24952c6dba@nixpkgs.nixlore.dev>
References: <433154@nixpkgs.nixlore.dev> <433154.patch.3c24952c6dba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433154#discussion_r2356693265
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -615,7 +620,7 @@ in
>          script = # bash
>            ''
>              set -uo pipefail
> -            export PATH="/bin:${cfg.package.util-linux}/bin:${pkgs.chroot-realpath}/bin"
> +            export PATH="/bin:${cfg.package.util-linux}/bin:${config.system.nixos-init.package}/bin"

```suggestion
            export PATH="/bin:${lib.makeBinPath [ cfg.package.util-linux config.system.nixos-init.package ]}"
```
Nit: `makeBinPath` would be less prone to breaks if outputs are being rearranged (and maybe a bit more readable too)
