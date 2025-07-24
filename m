From: "pelikanade" <pelikanade@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goldfish: init at 17.11.20
Date: Thu, 24 Jul 2025 03:25:31 +0000
Message-ID: <427863.rc2227240184@nixpkgs.nixlore.dev>
In-Reply-To: <427863.patch.d7abdeb938c8@nixpkgs.nixlore.dev>
References: <427863@nixpkgs.nixlore.dev> <427863.patch.d7abdeb938c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427863#discussion_r2227240184
X-GitHub-Login: pelikanade
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/goldfish/package.nix b/pkgs/by-name/go/goldfish/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "R7RS-small scheme implementation based on s7 scheme";
> +    homepage = "https://gitee.com/XmacsLabs/goldfish";
> +    license = lib.licenses.asl20;
> +    mainProgram = "goldfish";
> +    platforms = lib.platforms.all;

This fails to build on `darwin`:
```
[nix-shell:~/.cache/nixpkgs-review/pr-427863/nixpkgs]$ nix build .#goldfish
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'goldfish-17.11.18'
         whose name attribute is located at /nix/store/wxdkk1p0pnqbkpswndyjxp1apjgprffy-source/pkgs/stdenv/generic/make-derivation.nix:482:13

       … while evaluating attribute 'buildInputs' of derivation 'goldfish-17.11.18'
         at /nix/store/wxdkk1p0pnqbkpswndyjxp1apjgprffy-source/pkgs/stdenv/generic/make-derivation.nix:537:13:
          536|             depsHostHost = elemAt (elemAt dependencies 1) 0;
          537|             buildInputs = elemAt (elemAt dependencies 1) 1;
             |             ^
          538|             depsTargetTarget = elemAt (elemAt dependencies 2) 0;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘s7-11.5-unstable-2025-07-22’ in /nix/store/wxdkk1p0pnqbkpswndyjxp1apjgprffy-source/pkgs/by-name/s7/s7/package.nix:161 is not available on the requested hostPlatform
```
