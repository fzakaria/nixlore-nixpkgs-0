From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Add `rules` attrset option
Date: Sat, 21 Nov 2026 15:05:15 +0000
Message-ID: <589625.rc4653295854@nixpkgs.nixlore.dev>
In-Reply-To: <589625.patch.7ac7ee9f0449@nixpkgs.nixlore.dev>
References: <589625@nixpkgs.nixlore.dev> <589625.patch.7ac7ee9f0449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589625#discussion_r4653295854
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -426,13 +436,23 @@ in
> [...]
>  
>      services.udev.packages = [
>        config.systemd.package
> -      extraUdevRules
>        extraHwdbFile
> -    ];
> +    ]
> +    ++ lib.optionals (cfg.rules != { }) lib.mapAttrsToList (

This line would need parentheses, otherwise the `optionals` call only applies to `mapAttrsToList` and if the condition is false, you supply the rest of the arguments to `[]`.

Even simpler though is to just drop the condition, since `mapAttrsToList` on an empty attrset just returns an empty list.
