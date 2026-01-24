From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sat, 24 Jan 2026 19:49:27 +0000
Message-ID: <479368.rc2724541853@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2702067863@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2702067863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2724541853
X-GitHub-Login: gepbird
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

> @gepbird without having tested the script, I can see that -I nixpkgs=./. is missing from nix-prefetch.
It does need that too, even when having nixpkgs=./. on the NIX_PATH.

Oh, I added it to the `nix-shell` shebang instead of the `nix-prefetch` call, will change that in a minute.

> - Would it be okay to be added as a maintainer of this package? I would like to fix issues when new releases of the game break anything.
> - Would it be okay to add me as a [Co-authored-by](https://docs.github.com/en/pull-requests/committing-changes-to-your-project/creating-and-editing-commits/creating-a-commit-with-multiple-authors) to your commit a3d63cbf4b0e120c2dd6a1a1a19306199f337eb6? I don't mind if I am not mentioned in the git commit history for contributing by reviewing the code and participating in discussions; however, maybe it can be useful to know who has written the script in case it breaks or if something is unclear people could message me (e.g. by using git blame and seeing my email address).

Sure! By the way at the end all these commits will be squashed, we can keep the Co-authered-by on that. I can't add you as a maintainer as you don't have an entry in `maintainer-list.nix`.
