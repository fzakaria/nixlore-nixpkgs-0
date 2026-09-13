From: "quinneden" <quinneden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krunvm: fix aarch64-darwin support
Date: Sun, 13 Sep 2026 03:28:35 +0000
Message-ID: <562743.rc3998579878@nixpkgs.nixlore.dev>
In-Reply-To: <562743.r5189288365@nixpkgs.nixlore.dev>
References: <562743@nixpkgs.nixlore.dev> <562743.r5189288365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562743#discussion_r3998579878
X-GitHub-Login: quinneden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libkrun-efi/package.nix b/pkgs/by-name/li/libkrun-efi/package.nix
> @@ -51,14 +52,19 @@ let
> [...]
>        (lib.mesonBool "render-server" false)
>        (lib.mesonBool "venus" true)
>        (lib.mesonEnable "drm" false)
>      ];
>  
> +    postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
> +      find $out/lib -type f -name '*.dylib' -exec codesign --force -s - {} \;
> +    '';

```suggestion
```

I don't think it is necessary to do this codesigning, also the `isDarwin` check is unnecessary since this package is only compatible on `aarch64-darwin`.
