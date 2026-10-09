From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photocraft: init at 0.16.0
Date: Fri, 09 Oct 2026 07:41:41 +0000
Message-ID: <571418.rc4227825100@nixpkgs.nixlore.dev>
In-Reply-To: <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
References: <571418@nixpkgs.nixlore.dev> <571418.patch.f904ea2c9bfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571418#discussion_r4227825100
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/photocraft/package.nix b/pkgs/by-name/ph/photocraft/package.nix
> @@ -0,0 +1,157 @@
> [...]
> +    for size in 16 24 32 48 64 128 256 512; do
> +      install -Dm444 \
> +        ${finalAttrs.src}/assets/app-icon/hicolor/''${size}x''${size}/apps/ai.storyteller.photocraft.png \
> +        $out/share/icons/hicolor/''${size}x''${size}/apps/ai.storyteller.photocraft.png
> +    done
> +    install -Dm444 \
> +      ${finalAttrs.src}/assets/app-icon/hicolor/scalable/apps/ai.storyteller.photocraft.svg \
> +      $out/share/icons/hicolor/scalable/apps/ai.storyteller.photocraft.svg

You can simplify this; the entire `assets/app-icon/hicolor` directory is installed in upstream's packaging script ([link](https://github.com/storytold/photocraft/blob/ec350d64aedd019afc5eda290cc32909bc9bab7d/packaging/linux/package.sh#L62)).

I tested replacing this postInstall with the following:

```sh
mkdir -p $out/share/icons
cp -R assets/app-icon/hicolor $out/share/icons
```

And diffoscope shows no difference.
