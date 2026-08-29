From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arduino-cli: fix riscv64-linux build
Date: Sat, 29 Aug 2026 17:03:30 +0000
Message-ID: <557351.rc3887156737@nixpkgs.nixlore.dev>
In-Reply-To: <557351.patch.adf8f2189e8b@nixpkgs.nixlore.dev>
References: <557351@nixpkgs.nixlore.dev> <557351.patch.adf8f2189e8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557351#discussion_r3887156737
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arduino-cli/package.nix b/pkgs/by-name/ar/arduino-cli/package.nix
> @@ -47,7 +47,9 @@ let
>            "TestParseReferenceCores"
>            "TestPlatformSearch"
>            "TestPlatformSearchSorting"
> -        ];
> +        ]
> +        # This test fails with "platform is not available for your OS"
> +        ++ lib.optionals stdenv.hostPlatform.isRiscV64 [ "TestFindPlatformReleaseDependencies" ];

```suggestion
        ++ lib.optionals (!stdenv.hostPlatform.isx86 && !stdenv.hostPlatform.isAarch) [ "TestFindPlatformReleaseDependencies" ];
```
