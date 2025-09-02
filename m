From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] util-linux: use `systemdLibs`, minor cleanup
Date: Tue, 02 Sep 2025 07:06:48 +0000
Message-ID: <439122.rc2315123245@nixpkgs.nixlore.dev>
In-Reply-To: <439122.rc2314501801@nixpkgs.nixlore.dev>
References: <439122@nixpkgs.nixlore.dev> <439122.rc2314501801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439122#discussion_r2315123245
X-GitHub-Login: GrimmTheShrimp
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

Oh, i likely just forgot to remove that line, oops! Sorry.
I tried moving this to the lastlog output, but that would make the pc file fail to find the lastlog shared objects, which would break programs downstream of `util-linux`. So while `util-linux` builds either way, we *can not* actually move this to the lastlog output.
