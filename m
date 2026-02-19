From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passes: use buildPackages to fix crosscompiling
Date: Thu, 19 Feb 2026 12:23:21 +0000
Message-ID: <491759.rc2827551535@nixpkgs.nixlore.dev>
In-Reply-To: <491759.patch.ffd77e0d0629@nixpkgs.nixlore.dev>
References: <491759@nixpkgs.nixlore.dev> <491759.patch.ffd77e0d0629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491759#discussion_r2827551535
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/passes/package.nix b/pkgs/by-name/pa/passes/package.nix
> @@ -42,16 +43,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      libadwaita
>      libzint
> +    (python3.withPackages (pp: [ pp.pygobject3 ]))
>    ];
>  
> +  postInstall = ''
> +    patchShebangs --host --update $out/bin/passes
> +  '';

```suggestion
  postFixup = ''
    patchShebangs --host --update $out/bin/.passes-wrapped
  '';
```
Because this fixing not installing
