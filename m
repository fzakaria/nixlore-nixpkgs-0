From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Fix Python deps, the third time
Date: Sun, 24 Aug 2025 19:11:55 +0000
Message-ID: <436516.rc2296774708@nixpkgs.nixlore.dev>
In-Reply-To: <436516.rc2296772014@nixpkgs.nixlore.dev>
References: <436516@nixpkgs.nixlore.dev> <436516.rc2296772014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436516#discussion_r2296774708
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/qemu/default.nix b/pkgs/applications/virtualization/qemu/default.nix
> @@ -170,7 +170,9 @@ stdenv.mkDerivation (finalAttrs: {
>      perl
>  
>      # Don't change this to python3 and python3.pkgs.*, breaks cross-compilation
> -    (python3Packages.python.withPackages (ps: with ps; [ distlib ]))
> +    # And don't use `python.withPackages` directly, use `python.pythonOnBuildForHost.withPackages` instead
> +    # because the result of `withPackages` doesn't get respliced
> +    (python3Packages.python.pythonOnBuildForHost.withPackages (ps: with ps; [ distlib ]))

This is effectively a revert of https://github.com/NixOS/nixpkgs/commit/e651d115d5f2a6d37661578370993d345d97c71c and then addition of `python3Packages.distlib`. Putting it here for posterity.
