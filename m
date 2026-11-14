From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack-3d: init at 1.6.2
Date: Sat, 14 Nov 2026 02:45:12 +0000
Message-ID: <587902.rc4571028916@nixpkgs.nixlore.dev>
In-Reply-To: <587902.patch.ddc740d27233@nixpkgs.nixlore.dev>
References: <587902@nixpkgs.nixlore.dev> <587902.patch.ddc740d27233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587902#discussion_r4571028916
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nethack-3d/package.nix b/pkgs/by-name/ne/nethack-3d/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +    })
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/share/nethack-3d $out/bin
> +    cp -r dist electron package.json $out/share/nethack-3d/
> +    makeWrapper ${electron}/bin/electron $out/bin/nethack-3d \

```suggestion
    makeWrapper ${lib.getExe electron} $out/bin/nethack-3d \
```
