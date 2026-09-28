From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tclPackages.blt: init at 2.5.3
Date: Mon, 28 Sep 2026 09:55:42 +0000
Message-ID: <567657.rc4120812990@nixpkgs.nixlore.dev>
In-Reply-To: <567657.patch.4b080c1c92fe@nixpkgs.nixlore.dev>
References: <567657@nixpkgs.nixlore.dev> <567657.patch.4b080c1c92fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567657#discussion_r4120812990
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tcl-modules/by-name/bl/blt/package.nix b/pkgs/development/tcl-modules/by-name/bl/blt/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    tk
> +  ];
> +
> +  configureFlags = [
> +    "--with-tk=${tk}/lib"
> +    "--with-tkincls=${tk.dev}/include"
> +    "--x-includes=${libxext}/include"
> +    "--x-libraries=${libx11}/lib"

```suggestion
    "--with-tk=${lib.getLib tk}/lib"
    "--with-tkincls=${lib.getInclude tk}/include"
    "--x-includes=${lib.getInclude libxext}/include"
    "--x-libraries=${lib.getLib libx11}/lib"
```
