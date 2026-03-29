From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyxel: 2.3.18 -> 2.8.10
Date: Sun, 29 Mar 2026 15:35:51 +0000
Message-ID: <503713.rc3006362908@nixpkgs.nixlore.dev>
In-Reply-To: <503713.patch.c2b82e2346f1@nixpkgs.nixlore.dev>
References: <503713@nixpkgs.nixlore.dev> <503713.patch.c2b82e2346f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503713#discussion_r3006362908
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyxel/package.nix b/pkgs/by-name/py/pyxel/package.nix
> @@ -1,42 +1,57 @@
> [...]
> +
> +  build-system = with rustPlatform; [
> +    cargo
>      cargoSetupHook
>      maturinBuildHook
>      bindgenHook
> +    rustc
>    ];

`build-system` is for listing build-time python dependencies. These packages are not python packages, so I'd say keep the `nativeBuildInputs` version.

Also, I like to avoid using `with foo;` in lists, when not all of the packages in the list are actually coming from the `foo` attrset.

```suggestion
  nativeBuildInputs = [
    cargo
    rustc
    rustPlatform.cargoSetupHook
    rustPlatform.maturinBuildHook
    rustPlatform.bindgenHook
];
```
