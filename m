From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] difit: init at 3.1.10
Date: Tue, 05 May 2026 06:59:42 +0000
Message-ID: <481694.rc3186578618@nixpkgs.nixlore.dev>
In-Reply-To: <481694.patch.26fd89fe9afa@nixpkgs.nixlore.dev>
References: <481694@nixpkgs.nixlore.dev> <481694.patch.26fd89fe9afa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481694#discussion_r3186578618
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/difit/package.nix b/pkgs/by-name/di/difit/package.nix
> @@ -0,0 +1,78 @@
> [...]
> +    hash = "sha256-kXawH0S89TWjtExoFobeNZ6VbP/ZX/bUP+kB290CQzQ=";
> +  };
> +
> +  pnpmDeps = fetchPnpmDeps {
> +    inherit (finalAttrs) pname version src;
> +    pnpm = pnpm_10;
> +    fetcherVersion = 1;
> +    hash = "sha256-x0RyM2MmzJ9cpFh8P5P7gNwIM0MZSAGTx4sjurVDp1Y=";

Building on x86_64 leads to this hash error:
```
error: hash mismatch in fixed-output derivation '/nix/store/xdkj7zzz3qn7amnjivvys32gj9bw0a42-difit-pnpm-deps.drv':
         specified: sha256-x0RyM2MmzJ9cpFh8P5P7gNwIM0MZSAGTx4sjurVDp1Y=
            got:    sha256-yo251EZvxWSbtSyi6KTmnF1AyAFlug5pGP0WeGzavmI=
error: Cannot build '/nix/store/3nv7rzzp22mn49qv565rrx0mlvgjapwl-difit-3.0.3.drv'.
       Reason: 1 dependency failed.
```
