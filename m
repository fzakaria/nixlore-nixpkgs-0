From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pnpm_10_29_2: mark insecure
Date: Fri, 03 Jul 2026 10:24:22 +0000
Message-ID: <535889.c4875212269@nixpkgs.nixlore.dev>
In-Reply-To: <535889@nixpkgs.nixlore.dev>
References: <535889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535889#issuecomment-4875212269
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @gepbird It seems that pnpm 10.34.0 is also marked as insecure, that's why in my `nixpkgs.config.permittedInsecurePackages` example I specifically have `pnpm-10.34.0`, because that is what is refusing to evaluate:
> 
> ```
> error: Refusing to evaluate package 'pnpm-10.34.0' in /nix/store/w8w3fia26p35xays42lixahnzigsl8dv-source/pkgs/development/tools/pnpm/generic.nix:164 because it is marked as insecure
> 
>        Known issues:
>         - CVE-2026-55487
>         - CVE-2026-55698
>         - CVE-2026-55180
>         - CVE-2026-55697
> 
>        You can install it anyway by allowing this package, using the
>        following methods:
> 
>        a) To temporarily allow all insecure packages, you can use an environment
>           variable for a single invocation of the nix tools:
> 
>             $ export NIXPKGS_ALLOW_INSECURE=1
> 
>           Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
>                 then pass `--impure` in order to allow use of environment variables.
> 
>        b) for `nixos-rebuild` you can add ‘pnpm-10.34.0’ to
>           `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
>           like so:
> 
>             {
>               nixpkgs.config.permittedInsecurePackages = [
>                 "pnpm-10.34.0"
>               ];
>             }
> 
>        c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
>           ‘pnpm-10.34.0’ to `permittedInsecurePackages` in
>           ~/.config/nixpkgs/config.nix, like so:
> 
>             {
>               permittedInsecurePackages = [
>                 "pnpm-10.34.0"
>               ];
>             }
> ```

The `pnpm_10_34_0` warning must be coming from either `sharkey` or `vue-language-server`, which one are you using? (or both?). The package maintainer needs to fix it, please open an issue for it (or just ping the maintainers for the package here).
