From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] util-linux: use `systemdLibs`, minor cleanup
Date: Mon, 01 Sep 2025 23:29:35 +0000
Message-ID: <439122.rc2314655225@nixpkgs.nixlore.dev>
In-Reply-To: <439122.rc2314501801@nixpkgs.nixlore.dev>
References: <439122@nixpkgs.nixlore.dev> <439122.rc2314501801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439122#discussion_r2314655225
X-GitHub-Login: numinit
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

Looking at it deeper, @LordGrimmauld added it in 025e6374343d4729e4c70ef5a4eb0200ddfdecb0. Was there some reason we didn't bother moving that lib to the $lastlog output (but left it commented)? (it works either way)
