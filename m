From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: add tor.proxyHook
Date: Thu, 24 Jul 2025 16:16:42 +0000
Message-ID: <426763.rc2228969848@nixpkgs.nixlore.dev>
In-Reply-To: <426763.patch.a3947d986ff7@nixpkgs.nixlore.dev>
References: <426763@nixpkgs.nixlore.dev> <426763.patch.a3947d986ff7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426763#discussion_r2228969848
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tor/package.nix b/pkgs/by-name/to/tor/package.nix
> @@ -112,8 +113,17 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +      inherit (nixosTests) tor;
> +    } // callPackage ./proxy-hook-tests.nix { };
>      updateScript = callPackage ./update.nix { };
> +    proxyHook = makeSetupHook {
> +      name = "tor-proxy-hook";
> +      substitutions = {
> +        inherit coreutils gnugrep;
> +        tor = finalAttrs.finalPackage;

```suggestion
        tee = lib.getExe' coreutils "tee";
        grep = lib.getExe gnugrep;
        tor = lib.getExe finalAttrs.finalPackage;
```
