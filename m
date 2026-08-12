From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luvus: init at 0.11.0
Date: Wed, 12 Aug 2026 20:53:45 +0000
Message-ID: <546545.rc3770257533@nixpkgs.nixlore.dev>
In-Reply-To: <546545@nixpkgs.nixlore.dev>
References: <546545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546545#discussion_r3770257533
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bo/bohay/package.nix b/pkgs/by-name/bo/bohay/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +  # The test suite spawns real PTYs, `ps`, and child processes and reads $HOME,
> +  # all awkward inside the Nix sandbox; upstream CI runs the full suite on every
> +  # push, so the package build just compiles the release binary.
> +  doCheck = false;
> +
> +  # bohay shells out to these at runtime; bake them into PATH because NixOS has
> +  # no implicit global one. The user's own PATH is still appended, so a newer
> +  # git/gh they installed wins. `ps` is Linux-only here (procps); on Darwin the

>The user's own PATH is still appended, so a newer git/gh they installed wins.

The way it's set up below, `PATH` is *prepended*, which means that a custom version of Git or gh will lose out to the ones built by the derivation.  For something like `coreutils`, this is a great idea, but if you want to be able to override `git` and `gh`, you should suffix them.
