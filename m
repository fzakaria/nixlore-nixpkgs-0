From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ntpd-rs: cleanup, fetch upstream certificates patch
Date: Mon, 16 Mar 2026 22:42:15 +0000
Message-ID: <500513.rc2943374499@nixpkgs.nixlore.dev>
In-Reply-To: <500513.patch.d8a7f344d2d9@nixpkgs.nixlore.dev>
References: <500513@nixpkgs.nixlore.dev> <500513.patch.d8a7f344d2d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500513#discussion_r2943374499
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntpd-rs/package.nix b/pkgs/by-name/nt/ntpd-rs/package.nix
> @@ -25,55 +25,60 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +      sha256 = "sha256-2Yicq8P4TQJbhOSOVOXGmVAWEJdsDdaXKiQX40Z/oZY=";
> +    })
>    ];
>  
>    postPatch = ''
>      substituteInPlace utils/generate-man.sh \
> -      --replace-fail 'utils/pandoc.sh' 'pandoc'
> +      --replace-fail 'utils/pandoc.sh' '${lib.getExe pandoc}'

This isn't needed, as `pandoc` is already in $PATH via nativeBuildInputs

I'd actually be concerned about it breaking cross-comp, since this may inject `pandoc` from the target rather than the host, which obviously will break native execution during the build
