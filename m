From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octavePackages.{buildOctavePackage: allow specifying inputs for package tests, image: fix tests}
Date: Tue, 17 Mar 2026 02:02:57 +0000
Message-ID: <494226.rc2943949383@nixpkgs.nixlore.dev>
In-Reply-To: <494226.patch.4398adf72ef5@nixpkgs.nixlore.dev>
References: <494226@nixpkgs.nixlore.dev> <494226.patch.4398adf72ef5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494226#discussion_r2943949383
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/octave/run-pkg-test.nix b/pkgs/development/interpreters/octave/run-pkg-test.nix
> @@ -1,16 +1,24 @@
> [...]
> +    ]
> +    ++ nativeOctavePkgTestInputs;
>    }
>    ''
> +    # Put fontconfig cache somewhere writable. This is mostly used for packages
> +    # which expect to have a writable home.
> +    export XDG_CACHE_HOME=/tmp
> +    export FONTCONFIG_PATH='${fontconfig}/etc/fonts/'

Similarly, instead of hardcoding this, I'd change this to allow `env` to be provided above.

```suggestion
```
