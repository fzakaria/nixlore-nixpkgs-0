From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tofu-ls: generate schemes in preBuild
Date: Sun, 23 Nov 2025 00:41:41 +0000
Message-ID: <463723.rc2553583728@nixpkgs.nixlore.dev>
In-Reply-To: <463723.patch.57c530e41b0a@nixpkgs.nixlore.dev>
References: <463723@nixpkgs.nixlore.dev> <463723.patch.57c530e41b0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463723#discussion_r2553583728
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tofu-ls/package.nix b/pkgs/by-name/to/tofu-ls/package.nix
> @@ -23,6 +23,12 @@ buildGoModule (finalAttrs: {
>      "-s"
>    ];
>  
> +  # Generate schema
> +  # https://github.com/opentofu/tofu-ls/issues/129#issuecomment-3457512823
> +  preBuild = ''
> +    go generate .

Should be:
```suggestion
    go generate ./...
```

But it isn't going to work because it wants network access.
