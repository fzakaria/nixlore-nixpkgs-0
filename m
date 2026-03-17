From: "ravenjoad" <ravenjoad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] octavePackages.{buildOctavePackage: allow specifying inputs for package tests, image: fix tests}
Date: Tue, 17 Mar 2026 02:26:01 +0000
Message-ID: <494226.rc2944004216@nixpkgs.nixlore.dev>
In-Reply-To: <494226.rc2943926723@nixpkgs.nixlore.dev>
References: <494226@nixpkgs.nixlore.dev> <494226.rc2943926723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494226#discussion_r2944004216
X-GitHub-Login: ravenjoad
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

So long as `XDG_CACHE_HOME` is set to somewhere writable, then I figure the hook will be enough.
