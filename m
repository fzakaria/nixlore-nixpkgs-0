From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fractal: 12.1 -> 13
Date: Wed, 05 Nov 2025 16:17:15 +0000
Message-ID: <457234.rc2495230835@nixpkgs.nixlore.dev>
In-Reply-To: <457234.patch.81b673c8d1d3@nixpkgs.nixlore.dev>
References: <457234@nixpkgs.nixlore.dev> <457234.patch.81b673c8d1d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457234#discussion_r2495230835
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fractal/package.nix b/pkgs/by-name/fr/fractal/package.nix
> @@ -108,6 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
>    preFixup = ''
>      gappsWrapperArgs+=(
>        --prefix XDG_DATA_DIRS : "${glycin-loaders}/share"
> +      --prefix PATH : "${lib.makeBinPath [ bubblewrap ]}"

Image processing requires `bwrap` now.

```
2025-11-05T15:56:24.627910Z  WARN fractal::utils::media::image: Could not decode image: Could not spawn the following command. Is the used binary available? `"bwrap" "--unshare-all" "--die-with-parent" "--chdir" "/" "--ro-bind" "/usr" "/usr" "--dev" "/dev" "--ro-bind-try" "/etc/ld.so.cache" "/etc/ld.so.cache" "--ro-bind-try" "/nix/store" "/nix/store" "--tmpfs" "/tmp-home" "--tmpfs" "/tmp-run" "--clearenv" "--setenv" "HOME" "/tmp-home" "--setenv" "XDG_RUNTIME_DIR" "/tmp-run" "--setenv" "XDG_RUNTIME_DIR" "/run/user/1000" "--ro-bind" "/lib64" "/lib64" "--ro-bind" "/lib" "/lib" "--ro-bind" "/nix/store/62mcbqyhggkg0bgskaf1z4111qpkhy72-glycin-loaders-2.0.2/libexec/glycin-loaders/2+/glycin-image-rs" "/nix/store/62mcbqyhggkg0bgskaf1z4111qpkhy72-glycin-loaders-2.0.2/libexec/glycin-loaders/2+/glycin-image-rs" "--seccomp" "307" "/nix/store/62mcbqyhggkg0bgskaf1z4111qpkhy72-glycin-loaders-2.0.2/libexec/glycin-loaders/2+/glycin-image-rs" "--dbus-fd" "306"`: No such file or directory (os error 2)
```
