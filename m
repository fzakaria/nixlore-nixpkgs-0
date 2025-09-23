From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Tue, 23 Sep 2025 18:54:30 +0000
Message-ID: <444470.rc2373191914@nixpkgs.nixlore.dev>
In-Reply-To: <444470.rc2369712206@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.rc2369712206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2373191914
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

I've done this in latest.  I ended up going with `cygwin.newlib-cygwin` to avoid `cygwin.cygwin` things, and because `cygwinPackages` wouldn't fit in with the other os-specific stuff.  The package on cygwin is called `cygwin`, but the repo is `newlib-cygwin`, and it is technically newlib+cygwin, so I think that's reasonable.
