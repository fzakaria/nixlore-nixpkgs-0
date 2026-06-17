From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {d2, tala}: init and add support for tala layout engine
Date: Wed, 17 Jun 2026 15:11:41 +0000
Message-ID: <532664.rc3429274615@nixpkgs.nixlore.dev>
In-Reply-To: <532664.patch.f079a84c687e@nixpkgs.nixlore.dev>
References: <532664@nixpkgs.nixlore.dev> <532664.patch.f079a84c687e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532664#discussion_r3429274615
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/d2/d2/package.nix b/pkgs/by-name/d2/d2/package.nix
> @@ -48,10 +50,18 @@ buildGoModule (finalAttrs: {
> [...]
> +          libgbm
> +          playwright-driver.browsers
> +        ]
> +      }
> +  ''
> +  + lib.optionalString withTala ''
> +    wrapProgram $out/bin/d2 \
> +      --prefix PATH : ${lib.makeBinPath [ tala ]}

This would double-wrap, definitely don't want to do that. Merge with the other wrapper if rpath is not a viable solution.
