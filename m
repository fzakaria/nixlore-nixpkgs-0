From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambuddy: 1.2.5.1 -> 1.3.1
Date: Fri, 16 Oct 2026 11:53:08 +0000
Message-ID: <552387.rc4294365086@nixpkgs.nixlore.dev>
In-Reply-To: <552387.patch.963f7a87448f@nixpkgs.nixlore.dev>
References: <552387@nixpkgs.nixlore.dev> <552387.patch.963f7a87448f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552387#discussion_r4294365086
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambuddy/package.nix b/pkgs/by-name/ba/bambuddy/package.nix
> @@ -78,45 +108,26 @@ let
> [...]
> +    ];
>  
> -    mkdir -p $out/lib/bambuddy
> -    cp -r . $out/lib/bambuddy/
> -
> -    rm -rf $out/lib/bambuddy/static
> -    ln -s ${frontend} $out/lib/bambuddy/static
> +    python = python3.withPackages (_: finalAttrs.passthru.pythonPackages);

```suggestion
    python = python3Packages.python.withPackages (_: finalAttrs.passthru.pythonPackages);
```
