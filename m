From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsnav: init at 0.1
Date: Wed, 10 Dec 2025 19:39:28 +0000
Message-ID: <469669.rc2607983739@nixpkgs.nixlore.dev>
In-Reply-To: <469669.patch.d1d9bb82f943@nixpkgs.nixlore.dev>
References: <469669@nixpkgs.nixlore.dev> <469669.patch.d1d9bb82f943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469669#discussion_r2607983739
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fs/fsnav/package.nix b/pkgs/by-name/fs/fsnav/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +
> +  meta = {
> +    description = "3D filesystem navigator inspired by SGI FSN";
> +    homepage = "https://github.com/jtsiomb/fsnav";
> +    license = lib.licenses.gpl3Only;
> +    maintainers = with lib.maintainers; [ aaravrav ];
> +    mainProgram = "fsnav";
> +    platforms = with lib.platforms; linux;

sadly, `pkg-config` is [hardcoded](https://github.com/jtsiomb/fsnav/blob/31535d7f95e6bc54a1ced3b52d097be669254815/Makefile#L18)
and can't be found in cross-compilation[^1], so let's disable it[^2]
```suggestion
    platforms = with lib.platforms; linux;
    broken = !stdenv.buildPlatform.canExecute stdenv.hostPlatform;
```

[^1]: `nix-build path/to/nixpkgs -A pkgsCross.aarch64-multiplatform.fsnav` (specific platform doesn't matter)
[^2]: https://nixos.org/manual/nixpkgs/unstable/#var-meta-broken
