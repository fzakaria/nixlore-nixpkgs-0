From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] monaspace: refactor variants into separate packages
Date: Sat, 25 Oct 2025 06:08:01 +0000
Message-ID: <452315.rc2462599540@nixpkgs.nixlore.dev>
In-Reply-To: <452315.patch.8c5e02a568ec@nixpkgs.nixlore.dev>
References: <452315@nixpkgs.nixlore.dev> <452315.patch.8c5e02a568ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452315#discussion_r2462599540
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monaspace/package.nix b/pkgs/by-name/mo/monaspace/package.nix
> @@ -58,4 +33,35 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
> +      value = makeFont font;
> +    }))
> +    lib.listToAttrs
> +  ];
> +in
> +makePackages.static.overrideAttrs (old: {
> +  passthru = makePackages;
>  })

`overrideAttrs` should not be used in upstream `nixpkgs`, see [the contributing guidance for the reason why](https://github.com/NixOS/nixpkgs/tree/master/pkgs#overrideattrs-and-overridepythonattrs).


I was not aware that `pkgs/by-name` enforced a requirement that the output of `pkgs.${name}` be a single `mkDerivation` [noted here](https://github.com/NixOS/nixpkgs-vet/blob/main/README.md#nix-evaluation-checks), I think that this is why `makePackages` likely was flagged in the CI as it is a set of derivations.


We can use `symlinkJoin` instead. In this implementation the default behaviour is that `pkgs.monaspace` installs the `frozen` `static` and `variable` fonts, `pkgs.monaspace.woff` installs the webfont variants and individual font variants are available as `pkgs.monaspace.variant`, for example `pkgs.monaspace.frozen`. I have set it up in this way as this is the behavior the package had before.
```suggestion
symlinkJoin {
  pname = "monaspace";
  inherit (fonts) version;
  paths = builtins.attrValues noWoffFonts;
  passthru = allFonts // {
    woff = symlinkJoin {
      pname = "monaspace-webfonts";
      inherit (fonts) version;
      paths = builtins.attrValues woffFonts;
    };
  };
  inherit meta;
}
```
