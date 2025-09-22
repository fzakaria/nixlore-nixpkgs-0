From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 18:48:24 +0000
Message-ID: <444470.rc2369861553@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2369712206@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2369712206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2369861553
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/windows/default.nix b/pkgs/os-specific/windows/default.nix
> @@ -43,6 +44,26 @@ lib.makeScope newScope (
> [...]
> +    cygwin = callPackage ./cygwin {
> +      stdenv = stdenvNoLibc;
> +    };
> +
> +    # this is here to avoid symlinks being made to cygwin1.dll in /nix/store
> +    cygwin-nobin = cygwin // {
> +      bin = emptyDirectory;
> +    };

> It may be worth making a seperate cygwin pkgset, or make a sub pkgset so it's clear these are for Cygwin.

I was actually thinking of doing this, outside of `windows`.  I thought maybe `cygwinPackages`, but there's no precedent that I can see for something like that.  What do you think?

`w32api`, `cygwin` correspond to the package names in cygwin.
