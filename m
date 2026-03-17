From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octavePackages.{buildOctavePackage: allow specifying inputs for package tests, image: fix tests}
Date: Tue, 17 Mar 2026 01:53:33 +0000
Message-ID: <494226.rc2943926723@nixpkgs.nixlore.dev>
In-Reply-To: <494226.patch.4398adf72ef5@nixpkgs.nixlore.dev>
References: <494226@nixpkgs.nixlore.dev> <494226.patch.4398adf72ef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494226#discussion_r2943926723
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/run-pkg-test.nix b/pkgs/development/interpreters/octave/run-pkg-test.nix
> @@ -13,6 +14,11 @@ runCommand "${package.name}-pkg-test"
>      ++ nativeOctavePkgTestInputs;
>    }
>    ''
> +    # Put fontconfig cache somewhere writable. This is mostly used for packages
> +    # which expect to have a writable home.
> +    export XDG_CACHE_HOME=/tmp

The packages that need this can just use `writableTmpDirAsHomeHook`, no?

```suggestion
```
