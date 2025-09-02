From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] util-linux: use `systemdLibs`, minor cleanup
Date: Tue, 02 Sep 2025 09:17:23 +0000
Message-ID: <439122.rc2315454726@nixpkgs.nixlore.dev>
In-Reply-To: <439122.rc2314501801@nixpkgs.nixlore.dev>
References: <439122@nixpkgs.nixlore.dev> <439122.rc2314501801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439122#discussion_r2315454726
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ut/util-linux/package.nix b/pkgs/by-name/ut/util-linux/package.nix
> @@ -164,52 +165,46 @@ stdenv.mkDerivation (finalPackage: rec {
> [...]
> +    ln -svf "$mount/bin/"* $bin/bin/
> +
> +    moveToOutput sbin/swapon "$swap"
> +    moveToOutput sbin/swapoff "$swap"
> +    prefix=$swap _moveSbin
> +    ln -svf "$swap/bin/"* $bin/bin/
> +  ''
> +  # moveToOutput "lib/liblastlog2*" "$lastlog"

I pushed a new commit, please let me know if this is OK
