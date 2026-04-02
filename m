From: "de11n" <de11n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mpich: add dev and bin outputs
Date: Thu, 02 Apr 2026 19:13:47 +0000
Message-ID: <501334.rc3029863124@nixpkgs.nixlore.dev>
In-Reply-To: <501334.patch.fb9c32fb967f@nixpkgs.nixlore.dev>
References: <501334@nixpkgs.nixlore.dev> <501334.patch.fb9c32fb967f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501334#discussion_r3029863124
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
> @@ -49,17 +63,24 @@ stdenv.mkDerivation rec {
> [...]
>      "--enable-shared"
>      "--with-pm=${withPmStr}"
> -  ]
> -  ++ lib.optionals (lib.versionAtLeast gfortran.version "10") [
> -    "FFLAGS=-fallow-argument-mismatch" # https://github.com/pmodels/mpich/issues/4300
> -    "FCFLAGS=-fallow-argument-mismatch"
> +
> +    # NOTE: /etc is meant to contain MPICH configuration for both *compilers* (dev) and for *runtime* (out, bin).

```suggestion
    # NOTE: /etc is meant to contain MPICH configuration for both *compilers* (dev) and for *runtime* (out).
```
