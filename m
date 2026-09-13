From: "quinneden" <quinneden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krunvm: fix aarch64-darwin support
Date: Sun, 13 Sep 2026 03:24:35 +0000
Message-ID: <562743.rc3998566164@nixpkgs.nixlore.dev>
In-Reply-To: <562743.r5189288365@nixpkgs.nixlore.dev>
References: <562743@nixpkgs.nixlore.dev> <562743.r5189288365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562743#discussion_r3998566164
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libkrun-efi/package.nix b/pkgs/by-name/li/libkrun-efi/package.nix
> @@ -51,14 +52,19 @@ let
>        ninja
>        pkg-config
>        (buildPackages.python3.withPackages (ps: [ ps.pyyaml ]))
> -    ];
> +    ]
> +    ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.sigtool ];

```suggestion
    ];
```
