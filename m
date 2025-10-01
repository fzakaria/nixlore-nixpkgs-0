From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zsh: make AGPL dependency configurable
Date: Wed, 01 Oct 2025 15:32:03 +0000
Message-ID: <447395.rc2395030671@nixpkgs.nixlore.dev>
In-Reply-To: <447395.patch.0cc9205dd3f2@nixpkgs.nixlore.dev>
References: <447395@nixpkgs.nixlore.dev> <447395.patch.0cc9205dd3f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447395#discussion_r2395030671
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zs/zsh/package.nix b/pkgs/by-name/zs/zsh/package.nix
> @@ -87,6 +90,8 @@ stdenv.mkDerivation {
>    ]
>    ++ lib.optionals stdenv.hostPlatform.isLinux [
>      util-linux
> +  ]
> +  ++ lib.optionals (stdenv.hostPlatform.isLinux && enableYodl) [
>      yodl
>    ];

```suggestion
  ++ lib.optionals stdenv.hostPlatform.isLinux ([
    util-linux
  ]
  ++ lib.optionals enableYodl [
    yodl
  ]);
```
