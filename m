From: "liquidnya" <liquidnya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] hytale-launcher: init at 2026.03.03-a4f6003
Date: Fri, 23 Jan 2026 19:03:50 +0000
Message-ID: <479368.rc2722474199@nixpkgs.nixlore.dev>
In-Reply-To: <479368.rc2702067863@nixpkgs.nixlore.dev>
References: <479368@nixpkgs.nixlore.dev> <479368.rc2702067863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479368#discussion_r2722474199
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

I found the information on how update scripts are run in the [pkgs/README.me](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#automatic-package-updates) file.

- We can use `$UPDATE_NIX_OLD_VERSION` instead of `${NIXPKGS_ALLOW_UNFREE=1 nix eval --impure --raw -f . hytale-launcher.version}`.
- It says:
  > An update script will be usually run from the root of the Nixpkgs repository, but you should not rely on that.

See https://github.com/NixOS/nixpkgs/tree/master/pkgs/README.md#how-are-update-scripts-executed for details.
