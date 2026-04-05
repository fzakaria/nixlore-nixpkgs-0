From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] renpy: 8.4.1.25072401 -> 8.5.2.26010301-unstable-2026-03-27; add ulysseszhan as maintainer
Date: Sun, 05 Apr 2026 10:40:41 +0000
Message-ID: <504002.rc3036704016@nixpkgs.nixlore.dev>
In-Reply-To: <504002.patch.36837cc62c93@nixpkgs.nixlore.dev>
References: <504002@nixpkgs.nixlore.dev> <504002.patch.36837cc62c93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504002#discussion_r3036704016
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renpy/package.nix b/pkgs/by-name/re/renpy/package.nix
> @@ -1,45 +1,108 @@
> [...]
> +  # the minimal package contains only compiled python and cython files, and the example projects and the launcher are removed
> +  # one should use the minimal package in favor of the full package when packaging games, in which case only the game runtime is needed
> +  minimal ? false,
> +  # with this, you can click "Documentation" in the launcher to open local doc (otherwise it opens web doc)
> +  withDoc ? false,
> +  # set this to true if you want to use this package to develop and distribute games
> +  # set this to false if you just want to use this package as a runtime to play games
> +  withDistributedLibs ? false,

Should we default them to `!minimal` given that development is the main purpose of non-minimal `renpy` now?
