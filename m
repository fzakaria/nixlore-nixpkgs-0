From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowemu: init at 1.1.0
Date: Thu, 18 Sep 2025 00:16:47 +0000
Message-ID: <440511.rc2357093820@nixpkgs.nixlore.dev>
In-Reply-To: <440511.patch.213f7a3b1606@nixpkgs.nixlore.dev>
References: <440511@nixpkgs.nixlore.dev> <440511.patch.213f7a3b1606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440511#discussion_r2357093820
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sn/snowemu/package.nix b/pkgs/by-name/sn/snowemu/package.nix
> @@ -0,0 +1,84 @@
> [...]
> +    xorg.libXrandr
> +    xorg.libXi
> +  ];
> +
> +  postInstall = ''
> +    mv $out/bin/snow_frontend_egui $out/bin/snowemu
> +
> +    install -Dm644 docs/images/snow_icon.png $out/share/icons/hicolor/512x512/apps/${pname}.png

Please hardcode the name

Also that icon is way larger than 512x512. I think it should just go 
```suggestion
    install -Dm644 docs/images/snow_icon.png $out/share/icons/hicolor/apps/snowemu.png
```
