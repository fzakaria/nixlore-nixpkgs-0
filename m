From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dovecot_2_4: 2.4.2 -> 2.4.3
Date: Sat, 28 Mar 2026 02:30:20 +0000
Message-ID: <504136.rc3003991120@nixpkgs.nixlore.dev>
In-Reply-To: <504136.patch.5c91cd7ca056@nixpkgs.nixlore.dev>
References: <504136@nixpkgs.nixlore.dev> <504136.patch.5c91cd7ca056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504136#discussion_r3003991120
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovecot_pigeonhole/generic.nix b/pkgs/by-name/do/dovecot_pigeonhole/generic.nix
> @@ -68,10 +69,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -  preBuild = lib.optionalString (lib.strings.versionOlder version "2.4" && stdenv.isDarwin) ''
> +  preBuild = lib.optionalString (!isCurrent && stdenv.isDarwin) ''
>      export NIX_LDFLAGS="$NIX_LDFLAGS -undefined dynamic_lookup"
>    '';
>  
> +  # https://github.com/dovecot/pigeonhole/blob/2.4.3/src/plugins/settings/Makefile.am#L43-L44
> +  makeFlags = lib.optionals isCurrent [
> +    "PYTHON=${lib.getExe python3}"

```suggestion
    "PYTHON=${python3.pythonBuildForHost.interpreter}"
```
