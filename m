From: "xmnlz" <xmnlz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: fix build that may not be deterministic
Date: Wed, 08 Jul 2026 10:03:06 +0000
Message-ID: <539472.rc3543009689@nixpkgs.nixlore.dev>
In-Reply-To: <539472.patch.d655e286eb6a@nixpkgs.nixlore.dev>
References: <539472@nixpkgs.nixlore.dev> <539472.patch.d655e286eb6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539472#discussion_r3543009689
X-GitHub-Login: xmnlz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
> @@ -169,6 +174,12 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>      chmod u+w -R dist node_modules
>      find -type f \( -name "*.ts" -o -name "*.map" \) -exec rm -rf {} +
> +    rm -f node_modules/keytar/build/Makefile
> +    rm -f node_modules/keytar/build/binding.Makefile
> +    rm -f node_modules/keytar/build/config.gypi
> +    rm -f node_modules/keytar/build/keytar.target.mk
> +    rm -rf node_modules/keytar/build/Release/.deps
> +    rm -rf node_modules/keytar/build/Release/obj.target

```suggestion
    find dist node_modules -type f \( -name '*.ts' -o -name '*.map' \) -delete
    rm -f node_modules/keytar/build/{Makefile,binding.Makefile,config.gypi,keytar.target.mk}
    rm -rf node_modules/keytar/build/Release/{.deps,obj.target}
```

no behavior change, otherwise LGTM
