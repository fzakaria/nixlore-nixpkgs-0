From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {d2, tala}: init and add support for tala layout engine
Date: Thu, 18 Jun 2026 01:20:55 +0000
Message-ID: <532664.rc3432420955@nixpkgs.nixlore.dev>
In-Reply-To: <532664.rc3429274615@nixpkgs.nixlore.dev>
References: <532664@nixpkgs.nixlore.dev> <532664.rc3429274615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532664#discussion_r3432420955
X-GitHub-Login: kashw2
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

Thanks for spotting this, I've added `makeWrapperArgs` to include all the args and have removed the double wrap problem
