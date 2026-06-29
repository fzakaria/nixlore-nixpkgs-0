From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] folo: 0.6.3 -> 1.10.0; add nix-update-script
Date: Mon, 29 Jun 2026 14:55:32 +0000
Message-ID: <442838.rc3492619781@nixpkgs.nixlore.dev>
In-Reply-To: <442838.rc3488429388@nixpkgs.nixlore.dev>
References: <442838@nixpkgs.nixlore.dev> <442838.rc3488429388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442838#discussion_r3492619781
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/folo/package.nix b/pkgs/by-name/fo/folo/package.nix
> @@ -67,6 +71,8 @@ stdenv.mkDerivation rec {
>  
>    dontCheckForBrokenSymlinks = true;
>  
> +  pnpmInstallFlags = [ "--shamefully-hoist" ];

Seems like I was hitting a knows race condition https://github.com/pnpm/pnpm/issues/10179

```
ERR_PNPM_ENOENT  ENOENT: no such file or directory, rename 'node_modules/@tsslint/core/node_modules/_tmp_105_7ffb228c520fb89fec1d5ed6e315ba15' -> 'node_modules/@tsslint/core/node_modules/esbuild'
```

Seems like pnpm v11 fixes this, will try using it here.
