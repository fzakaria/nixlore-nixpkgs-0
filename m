From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.exceptiongroup: fix build on staging
Date: Sat, 07 Feb 2026 16:17:04 +0000
Message-ID: <487915.rc2777739111@nixpkgs.nixlore.dev>
In-Reply-To: <487915.patch.294b175b8b15@nixpkgs.nixlore.dev>
References: <487915@nixpkgs.nixlore.dev> <487915.patch.294b175b8b15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487915#discussion_r2777739111
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/exceptiongroup/default.nix b/pkgs/development/python-modules/exceptiongroup/default.nix
> @@ -21,6 +22,14 @@ buildPythonPackage rec {
> [...]
>  
> +  # CPython fixed https://github.com/python/cpython/issues/141732 in
> +  # https://github.com/python/cpython/pull/141736, but exceptiongroup 1.3.1,
> +  # including its test suite, still matches the old repr behavior.
> +  # The CPython fix has only been backported to 3.13 so far, where it was
> +  # first included in version 3.13.12, so we only need to patch for 3.13
> +  # and 3.15+.
> +  patches = lib.optional (isPy313 || pythonAtLeast "3.15") ./match-repr-fix.patch;

Maybe also link to https://github.com/agronholm/exceptiongroup/issues/154?
