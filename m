From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Sun, 18 Jan 2026 10:05:12 +0000
Message-ID: <479368.rc2702277574@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2702067863@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2702067863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2702277574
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

> @gepbird Note that I have to run it with NIX_PATH="nixpkgs=$(pwd)", because the NIX_PATH on my machine is nixpkgs=flake:nixpkgs and nix-prefetch does not work with flake paths.
The reason for it being flake:nixpkgs on my machine is because I am using a flake and it sets this:

I see, so it's a `nix-prefetch` issue unfortunately. An other update script calls it with [`nix-prefetch -I 'nixpkgs=../../../../..'`](https://github.com/NixOS/nixpkgs/blob/5c52255083b4ffe73d1d3845fe3cddc2b17f9919/pkgs/by-name/in/invidious/update.sh#L54), we could use it similarly here too, but probably we want `-I nixpkgs='.'` as the update script should be executed from the root of nixpkgs.

> I am also wondering if it would be better to move the update script into its own file next to the package.nix.

Good idea, initially I thought we can get away with a few lines and it's not worth creating a separate file, but now it's getting quite long.
