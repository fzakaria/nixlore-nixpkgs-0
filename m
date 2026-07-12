From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/i18n/input-method: disallow gtk{2,3}.dev in closure
Date: Sun, 12 Jul 2026 19:43:35 +0000
Message-ID: <509330.rc3566989449@nixpkgs.nixlore.dev>
In-Reply-To: <509330.patch.778f1c65751d@nixpkgs.nixlore.dev>
References: <509330@nixpkgs.nixlore.dev> <509330.patch.778f1c65751d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509330#discussion_r3566989449
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/i18n/input-method/default.nix b/nixos/modules/i18n/input-method/default.nix
> @@ -23,11 +23,16 @@ let
>          allowSubstitutes = false;
>          buildInputs = [
>            cfg.package
> +          pkgs.gtk2.dev
> +        ];
> +
> +        disallowedReferences = [
> +          pkgs.gtk2.dev

make-derivation.nix picks the .dev output by default.

It's better to use `getX` instead of of `.X` so the eval won't fail if someone for some reason has removed the dev output from the drv.

```suggestion
          pkgs.gtk2
        ];

        disallowedReferences = [
          (lib.getDev pkgs.gtk2)
```
