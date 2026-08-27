From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] font-manager: fix build issue
Date: Thu, 27 Aug 2026 22:59:15 +0000
Message-ID: <557155.rc3876515887@nixpkgs.nixlore.dev>
In-Reply-To: <557155.patch.0658f7b584ac@nixpkgs.nixlore.dev>
References: <557155@nixpkgs.nixlore.dev> <557155.patch.0658f7b584ac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557155#discussion_r3876515887
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/font-manager/package.nix b/pkgs/by-name/fo/font-manager/package.nix
> @@ -47,6 +47,12 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>        hash = "sha256-bRn+jVjBu6ZqmQCErgcqxv6OyFa4hkPYB5bvK7rEibA=";
>      })
> +    # TODO: drop this patch when merged upstream, see FontManager/font-manager#468
> +    (fetchpatch {
> +      name = "fix-compilation-error-with-newer-vala-versions.patch";
> +      url = "https://github.com/FontManager/font-manager/commit/e2ad529a88929bbc76906ac78260dacf4d8c8c6b.patch";
> +      hash = "sha256-NmA9w61NRuoUG+Rnwpf0Q6OuDvf1eR/kdMJFApJwtCw=";
> +    })

This commit has not been merged upstream, so it might disappear in the future. Please vendor the patch instead.

See [`pkgs/README.md`](https://github.com/NixOS/nixpkgs/blob/4a880f5b9cc085eea94c66a4e46b00326ca78d3d/pkgs/README.md#patches) for details.
