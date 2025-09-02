From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] util-linux: use `systemdLibs`, minor cleanup
Date: Tue, 02 Sep 2025 07:12:13 +0000
Message-ID: <439122.rc2315137230@nixpkgs.nixlore.dev>
In-Reply-To: <439122.rc2314501801@nixpkgs.nixlore.dev>
References: <439122@nixpkgs.nixlore.dev> <439122.rc2314501801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439122#discussion_r2315137230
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

There is also this comment:
https://github.com/NixOS/nixpkgs/blob/d7600c775f877cd87b4f5a831c28aa94137377aa/nixos/modules/security/pam.nix#L2326-L2327

So it might make sense to do the following "here" (well, in the systemd-conditional block) too while cleaning house:
```nix
substituteInPlace $lastlog/lib/systemd/system/lastlog2-import.service \
  --replace-fail "/usr/bin/mv" "${lib.getExe' coreutils "mv"}"
```

But that is a different change, and one where i did not yet get around to the cleanup yet, sorry!
