From: "RizRiyz" <RizRiyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luvus: init at 0.11.0
Date: Thu, 13 Aug 2026 00:58:36 +0000
Message-ID: <546545.rc3771545460@nixpkgs.nixlore.dev>
In-Reply-To: <546545.rc3770257533@nixpkgs.nixlore.dev>
References: <546545@nixpkgs.nixlore.dev> <546545.rc3770257533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546545#discussion_r3771545460
X-GitHub-Login: RizRiyz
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

@coolcuber  thanks for noticing that. 

The comment said appended but the code prepended, so it was doing the opposite of what it claimed. Now `git`, `gh` and `openssh` use `--suffix` so our own copies win, and `bashInteractive` and `coreutils` stay on `--prefix` as you suggested. The comment explains the split instead of describing the wrong thing.

I also dropped `procps`. On Linux bohay walks `/proc` directly and only falls back to `ps` if `/proc` is not mounted, and `ps` cannot work in that case either. macOS uses the system `ps`. So it was never reachable.

Also bumped to 0.10.1 with fresh hashes. Built on aarch64-darwin and confirmed the wrapper comes out with the intended prefix/suffix ordering.
