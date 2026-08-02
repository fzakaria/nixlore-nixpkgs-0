From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ifupdown-ng: unstable-2025-09-12 -> 0.13.0, fix dependencies and check
Date: Sun, 02 Aug 2026 15:29:06 +0000
Message-ID: <536753.rc3699521028@nixpkgs.nixlore.dev>
In-Reply-To: <536753.rc3660711712@nixpkgs.nixlore.dev>
References: <536753@nixpkgs.nixlore.dev> <536753.rc3660711712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536753#discussion_r3699521028
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/if/ifupdown-ng/package.nix b/pkgs/by-name/if/ifupdown-ng/package.nix
> @@ -5,41 +5,77 @@
> [...]
> -    # The Makefile hardcodes -static; remove it to build dynamically.
> -    substituteInPlace Makefile \
> -      --replace-fail ' -static ' ' '
> -
>      # replace _PATH_STDPATH with a path that includes nix store locations.
>      # ifupdown-ng sets PATH to this value before running executor scripts.
>      substituteInPlace libifupdown/lifecycle.c \
>        --replace-fail '_PATH_STDPATH' '"${

if we can make `getenv('PATH')` working without being ridiculously invasive that would be a good solution for `nix`... services can provide `PATH` and regular cli usage could use a wrapper

sounds reasonable to me :+1:
