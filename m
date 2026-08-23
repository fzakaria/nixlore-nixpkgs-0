From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-commonmark: fix version; enable strictDeps, structuredAttrs
Date: Sun, 23 Aug 2026 03:36:49 +0000
Message-ID: <555587.rc3837627222@nixpkgs.nixlore.dev>
In-Reply-To: <555587.rc3837623120@nixpkgs.nixlore.dev>
References: <555587@nixpkgs.nixlore.dev> <555587.rc3837623120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555587#discussion_r3837627222
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gu/guile-commonmark/package.nix b/pkgs/by-name/gu/guile-commonmark/package.nix
> @@ -28,6 +31,12 @@ stdenv.mkDerivation {
>      guile
>    ];
>  
> +  configureFlags = [
> +    # programs that the configure script looks for
> +    "GUILE=${lib.getExe guile}"
> +    "GUILD=${lib.getBin guile}/bin/guild"
> +  ];

No, `nativeBuildInputs` is definitely better, I wasn't thinking about cross.
