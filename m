From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman-desktop: disable pnpm auto-bump & derive `.desktop` entry
Date: Sat, 06 Jun 2026 01:37:37 +0000
Message-ID: <527041.rc3366263256@nixpkgs.nixlore.dev>
In-Reply-To: <527041.patch.7a77089c8fc2@nixpkgs.nixlore.dev>
References: <527041@nixpkgs.nixlore.dev> <527041.patch.7a77089c8fc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527041#discussion_r3366263256
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/podman-desktop/package.nix b/pkgs/by-name/po/podman-desktop/package.nix
> @@ -51,11 +49,9 @@ stdenv.mkDerivation (finalAttrs: {
>  
>          new_node_major="$(get_major_version '.engines.node')"
>          new_electron_major="$(get_major_version '.devDependencies.electron')"
> -        new_pnpm_major="$(get_major_version '.packageManager')"
>  
>          sed -i -E "s/nodejs_[0-9]+/nodejs_$new_node_major/g" "$PKG_FILE"
>          sed -i -E "s/electron_[0-9]+/electron_$new_electron_major/g" "$PKG_FILE"
> -        sed -i -E "s/pnpm_[0-9]+/pnpm_$new_pnpm_major/g" "$PKG_FILE"

I did some digging on why we have to pin to `pnpm_10_29_2` and can't use `pnpm_10`.

The original hard-pin was done because of [a lockfile regression](https://github.com/pnpm/pnpm/issues/10601) in `pnpm` 10.29.3+. `pnpm` did not fix it and probably won't at all, but `electron-builder` that was broken by the regression [did](https://github.com/electron-userland/electron-builder/issues/9603) and the fix is available since `electron-builder` = `26.8.2`.

`podman-desktop` [bumped](https://github.com/podman-desktop/podman-desktop/pull/16554) its `electron-builder` to `26.8.2` since `1.26.0`. Since our tree is on `1.27.2`, we should be able to just drop the hard pin and switch back to `pnpm_10`, as was originally done before the regression. (I confirmed locally that the app can be built with `pnpm_10` for both platforms.)

With this done, we will no longer need to drop this update script rule.

---

For this reason, I think this patch should be dropped and replaced by the one that would switch back to `pnpm_10`. Thanks.
