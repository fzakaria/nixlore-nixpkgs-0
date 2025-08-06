From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chataigne: init at 1.9.24
Date: Wed, 06 Aug 2025 10:30:50 +0000
Message-ID: <429215.rc2256725348@nixpkgs.nixlore.dev>
In-Reply-To: <429215.rc2255114820@nixpkgs.nixlore.dev>
References: <429215@nixpkgs.nixlore.dev> <429215.rc2255114820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429215#discussion_r2256725348
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ch/chataigne/update.sh b/pkgs/by-name/ch/chataigne/update.sh
> @@ -0,0 +1,42 @@
> [...]
> +if [[ "$currentVersion" = "$version" ]]; then
> +    echo >&2 '=== No version change. Skipping!'
> +    exit 0
> +fi
> +
> +echo >&2 '=== Updating package.nix ...'
> +
> +# TODO: recommend this to zoom-us maintainer instead of prefetch and --system

I replaced everything below ["Downloading packages and..." in zoom's update script](https://github.com/NixOS/nixpkgs/blob/5b09dc45f24cf32316283e62aec81ffee3c3e376/pkgs/by-name/zo/zoom-us/update.sh#L17) with

```shell
cd "$nixpkgs" && update-source-version pkgsCross.aarch64-darwin.zoom-us "$version_aarch64_darwin" --ignore-same-version --print-changes
cd "$nixpkgs" && update-source-version pkgsCross.x86_64-darwin.zoom-us "$version_x86_64_darwin" --ignore-same-version --print-changes
cd "$nixpkgs" && update-source-version pkgsCross.x86_64-linux.zoom-us "$version_x86_64_linux" --ignore-same-version --print-changes
```

which should essentially do what [this pull request's update script is doing in `doCross`](https://github.com/NixOS/nixpkgs/blob/c656e00a21df6c42d6b57e9f8abf6cdf20e7b1ce/pkgs/by-name/ch/chataigne/update.sh#L24) (tested with [current `nixos-unstable`](https://github.com/NixOS/nixpkgs/tree/5b09dc45f24cf32316283e62aec81ffee3c3e376)).

However, after artificially causing an update by changing the version numbers and hashes to an older version, zoom's update script failed with:

> update-source-version: error: Couldn't figure out where out where to patch in new version in 'pkgsCross.aarch64-darwin.zoom-us'!

Adding `--version-key` and `--source-key` arguments as before resulted in

> error: attribute 'x86_64-linux' in selection path 'pkgsCross.x86_64-linux.zoom-us.name' not found

I don't know what's happening here -- I don't know how these update mechanisms work and how they usually figure out where to patch files.  It might be related to the fact that zoom versions differ across platforms.
