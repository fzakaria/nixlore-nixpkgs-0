From: "quinneden" <quinneden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krunvm: fix aarch64-darwin support
Date: Sun, 13 Sep 2026 03:29:40 +0000
Message-ID: <562743.rc3998583382@nixpkgs.nixlore.dev>
In-Reply-To: <562743.r5189288365@nixpkgs.nixlore.dev>
References: <562743@nixpkgs.nixlore.dev> <562743.r5189288365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562743#discussion_r3998583382
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libkrun-efi/package.nix b/pkgs/by-name/li/libkrun-efi/package.nix
> @@ -110,7 +116,8 @@ stdenv.mkDerivation (finalAttrs: {
>      rustc
>      rustPlatform.bindgenHook
>      rustPlatform.cargoSetupHook
> -  ];
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.sigtool ];

```suggestion
  ];
```
