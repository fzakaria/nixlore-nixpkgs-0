From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steel-language-server: init at 0-unstable-2026-01-15
Date: Fri, 09 Jan 2026 15:12:54 +0000
Message-ID: <452978.rc2676562284@nixpkgs.nixlore.dev>
In-Reply-To: <452978.patch.3dd13a7e2956@nixpkgs.nixlore.dev>
References: <452978@nixpkgs.nixlore.dev> <452978.patch.3dd13a7e2956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452978#discussion_r2676562284
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steel/package.nix b/pkgs/by-name/st/steel/package.nix
> @@ -31,32 +35,38 @@ rustPlatform.buildRustPackage {
> [...]
> -    curl
>      makeBinaryWrapper
>      pkg-config
>      rustPlatform.bindgenHook
>      installShellFiles
> -  ];
> +  ]
> +  ++ lib.optional includeForge [ curl ];

```suggestion
  ++ lib.optionals includeForge [ curl ];
```
