From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] writers.writeNginxConfig: fix cross compilation
Date: Fri, 12 Jun 2026 19:10:29 +0000
Message-ID: <529278.rc3405670585@nixpkgs.nixlore.dev>
In-Reply-To: <529278.patch.d72cff76c8d6@nixpkgs.nixlore.dev>
References: <529278@nixpkgs.nixlore.dev> <529278.patch.d72cff76c8d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529278#discussion_r3405670585
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
> @@ -1101,11 +1103,15 @@ rec {
> [...]
>          __structuredAttrs = true;
> -        nativeBuildInputs = [ gixy ];
> +        nativeBuildInputs = [
> +          gixy
> +          gnused
> +          nginx-config-formatter
> +        ];
>        } # sh

```suggestion
        nativeBuildInputs = [
          gixy
          nginx-config-formatter
        ];
} # sh
```
gnused from `pkgsBuildHost` is already on PATH by default in stdenv. It was never required to write `getExe` in the first place.
