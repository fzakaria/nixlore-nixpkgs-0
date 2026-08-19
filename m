From: "Gliczy" <Gliczy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] proton-ge-bin: GE-Proton11-3 -> GE-Proton11-5, add support for aarch64-linux
Date: Wed, 19 Aug 2026 12:58:36 +0000
Message-ID: <551916.rc3813148374@nixpkgs.nixlore.dev>
In-Reply-To: <551916.rc3812946217@nixpkgs.nixlore.dev>
References: <551916@nixpkgs.nixlore.dev> <551916.rc3812946217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551916#discussion_r3813148374
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dw/dwproton-bin/package.nix b/pkgs/by-name/dw/dwproton-bin/package.nix
> @@ -9,26 +10,34 @@
>  proton-ge-bin.overrideAttrs (
>    finalAttrs: _: {
>      inherit steamDisplayName;
> +    inherit (finalAttrs.passthru.variants.${stdenvNoCC.hostPlatform.system}) src toolName;

Functionality wise, I don't think so. But, without this nix will complain about `proton-ge-bin` having it's `version` overridden and not it's `src`.

```
evaluation warning: proton-ge-bin-GE-Proton11-5 was overridden with `version` but not `src` at /nix/store/97aac8bwxakvyxlsc86hagd1nkx7xa8g-source/pkgs/by-name/dw/dwproton-bin/package.nix:16:5.

                    This is most likely not what you want. In order to properly change the version of a package, override
                    both the `version` and `src` attributes:

                    hello.overrideAttrs (oldAttrs: rec {
                      version = "1.0.0";
                      src = pkgs.fetchurl {
                        url = "mirror://gnu/hello/hello-${version}.tar.gz";
                        hash = "...";
                      };
                    })

                    (To silence this warning, set `__intentionallyOverridingVersion = true` in your `overrideAttrs` call.)

```

I think it's worth keeping.
