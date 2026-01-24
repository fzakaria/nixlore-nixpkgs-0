From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sat, 24 Jan 2026 18:03:16 +0000
Message-ID: <479368.rc2724450089@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2702067863@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2702067863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2724450089
X-GitHub-Login: liquidnya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hytale-launcher/package.nix b/pkgs/by-name/hy/hytale-launcher/package.nix
> @@ -0,0 +1,248 @@
> [...]
> +
> +        update "x86_64-linux" \
> +          "$(launcherJq '.download_url.linux.amd64.sha256')" \
> +          "$(launcherJq '.download_url.linux.amd64.url')"
> +
> +        update "aarch64-darwin" \
> +          "$(launcherJq '.download_url.darwin.arm64.sha256')" \
> +          "$(launcherJq '.download_url.darwin.arm64.url')"

> Please let me know if you want to change anything on it.

@gepbird without having tested the script, I can see that `-I nixpkgs=./.` is missing from `nix-prefetch`.
It does need that too, even when having `nixpkgs=./.` on the `NIX_PATH`.

> dropped --pure as I was getting this error:
> ```
> copying path '/nix/store/clv1pd90ggci9f92dqss3kyixfw70lh6-stdenv-darwin' from 'https://cache.nixos.org'...
> error: derivation '/nix/store/vs0vy1gyjj1j462y08kziligxlm88a9s-source.drv' requested impure path '/bin/sh', but it was not in allowed-impure-host-deps
> update-source-version: error: Couldn't figure out new hash of 'hytale-launcher.src'!
> ```

I will take a look at this!

I also have some questions:
- Would it be okay to be added as a maintainer of this package? I would like to fix issues when new releases of the game break anything.
- Would it be okay to add me as a [Co-authored-by](https://docs.github.com/en/pull-requests/committing-changes-to-your-project/creating-and-editing-commits/creating-a-commit-with-multiple-authors) to your commit `a3d63cbf4b0e120c2dd6a1a1a19306199f337eb6`? I don't mind if I am not mentioned in the git commit history for contributing by reviewing the code and participating in discussions; however, maybe it can be useful to know who has written the script in case it breaks or if something is unclear people could message me (e.g. by using git blame and seeing my email address).
