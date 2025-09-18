From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/top-level: fix cutoffPackages without initialRamdisk
Date: Thu, 18 Sep 2025 21:35:58 +0000
Message-ID: <444133.rc2361246408@nixpkgs.nixlore.dev>
In-Reply-To: <444133.patch.313fa9dc99b2@nixpkgs.nixlore.dev>
References: <444133@nixpkgs.nixlore.dev> <444133.patch.313fa9dc99b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444133#discussion_r2361246408
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -283,8 +283,8 @@ in
>        };
>  
>        cutoffPackages = mkOption {
> -        default = [ config.system.build.initialRamdisk ];
> -        defaultText = literalExpression "[ config.system.build.initialRamdisk ]";
> +        default = lib.optional config.boot.initrd.enable [ config.system.build.initialRamdisk ];
> +        defaultText = literalExpression "lib.optional config.boot.initrd.enable [ config.system.build.initialRamdisk ]";

```suggestion
        default = lib.optionals config.boot.initrd.enable [ config.system.build.initialRamdisk ];
        defaultText = literalExpression "lib.optionals config.boot.initrd.enable [ config.system.build.initialRamdisk ]";
```

`lib.optional true [ 123 ]` is `[ [ 123 ] ]`.

Otherwise, this seems sensible to me. cc @ElvishJerricco as initrd‐knower
