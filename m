From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opencode{,-desktop}: 1.18.13 -> 1.18.16
Date: Mon, 10 Aug 2026 22:33:24 +0000
Message-ID: <550458.rc3753913047@nixpkgs.nixlore.dev>
In-Reply-To: <550458.patch.da99d514c7ba@nixpkgs.nixlore.dev>
References: <550458@nixpkgs.nixlore.dev> <550458.patch.da99d514c7ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550458#discussion_r3753913047
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
> @@ -96,13 +97,20 @@ stdenvNoCC.mkDerivation (finalAttrs: {
> [...]
>      substituteInPlace packages/script/src/index.ts \
>        --replace-fail 'throw new Error(`This script requires bun@''${expectedBunVersionRange}' \
>                       'console.warn(`Warning: This script requires bun@''${expectedBunVersionRange}'
> +    # Skip the smoke test
> +    substituteInPlace packages/opencode/script/build.ts \
> +      --replace-fail 'if (item.os === process.platform && item.arch === process.arch && !item.abi)' \
> +                     'if (false)'
>    '';

```suggestion
  postPatch =
    # Relax Bun version check to be a warning instead of an error
    ''
      substituteInPlace packages/script/src/index.ts \
       --replace-fail \
         'throw new Error(`This script requires bun@''${expectedBunVersionRange}' \
         'console.warn(`Warning: This script requires bun@''${expectedBunVersionRange}'
    ''
    # Skip the smoke test
    + ''
      substituteInPlace packages/opencode/script/build.ts \
        --replace-fail
          'if (item.os === process.platform && item.arch === process.arch && !item.abi)' \
          'if (false)'
    '';
```
Also, move `postPatch` right below `src` please.
