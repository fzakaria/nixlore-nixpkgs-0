From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] entire: add maintainer squishykid and fixup
Date: Tue, 17 Feb 2026 20:33:02 +0000
Message-ID: <491408.rc2818954510@nixpkgs.nixlore.dev>
In-Reply-To: <491408.patch.a753daf9daa8@nixpkgs.nixlore.dev>
References: <491408@nixpkgs.nixlore.dev> <491408.patch.a753daf9daa8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491408#discussion_r2818954510
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/entire/package.nix b/pkgs/by-name/en/entire/package.nix
> @@ -29,8 +29,14 @@ buildGoModule (finalAttrs: {
> [...]
>      "-w"
> +    "-X=github.com/entireio/cli/cmd/entire/cli/buildinfo.Version=${finalAttrs.version}"
> +    "-X=github.com/entireio/cli/cmd/entire/cli/buildinfo.Commit=${finalAttrs.src.rev}"
>    ];
>  
> +  preCheck = ''
> +    export HOME=$TMPDIR
> +  '';

This can be done by using the `writableTmpDirAsHomeHook` in `nativeCheckInputs`
