From: "janhencic" <janhencic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] remark42: init at 1.15.0
Date: Thu, 05 Feb 2026 13:46:46 +0000
Message-ID: <483661.rc2769268425@nixpkgs.nixlore.dev>
In-Reply-To: <483661.rc2766408097@nixpkgs.nixlore.dev>
References: <483661@nixpkgs.nixlore.dev> <483661.rc2766408097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483661#discussion_r2769268425
X-GitHub-Login: janhencic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/remark42/package.nix b/pkgs/by-name/re/remark42/package.nix
> @@ -0,0 +1,128 @@
> [...]
> +      pnpm_8
> +      pnpmConfigHook
> +    ];
> +
> +    pnpmDeps = fetchPnpmDeps {
> +      inherit (finalAttrs) pname version src;
> +      sourceRoot = "${finalAttrs.src.name}/${frontendDir}";
> +      pnpm = pnpm_8;

I tried it out and it doesn’t work: upstream [restricts](https://github.com/umputun/remark42/blob/cdad560df3b9c4b9b7f2263f1fa41fd1f59d72b6/frontend/apps/remark42/package.json#L24-L27) pnpm to to `8.*`, so pnpm 10 fails with `ERR_PNPM_UNSUPPORTED_ENGINE`.

It also constrains node to `<=22.*`, so I [pinned](https://github.com/NixOS/nixpkgs/pull/483661/commits/a041b05417118c0a3d2ef00f5fda940838bcfc9f) Node to 22 to match upstream.
