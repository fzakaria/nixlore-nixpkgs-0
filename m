From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] euro-office-documentserver: init at 9.3.7-1
Date: Sat, 11 Apr 2026 22:03:02 +0000
Message-ID: <504934.rc3068654221@nixpkgs.nixlore.dev>
In-Reply-To: <504934.patch.10b7e08b1530@nixpkgs.nixlore.dev>
References: <504934@nixpkgs.nixlore.dev> <504934.patch.10b7e08b1530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504934#discussion_r3068654221
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/euro-office-documentserver/package.nix b/pkgs/by-name/eu/euro-office-documentserver/package.nix
> @@ -0,0 +1,237 @@
> [...]
> +  });
> +
> +  # https://github.com/ONLYOFFICE/document-server-package/blob/master/common/documentserver/bin/documentserver-generate-allfonts.sh.m4
> +  x2t-with-fonts-and-themes = runCommand "x2t-with-fonts-and-themes" { } ''
> +    mkdir -p $out/web
> +    mkdir -p $out/converter
> +    mkdir -p $out/images
> +    mkdir -p $out/fonts

Nitpick: this can be simplified


```suggestion
    mkdir -p $out/{web,converter,images,fonts}
```

Also, `stdenvNoCC.mkDerivation` instead of `runCommand` is my strong preference since:

- It has better compatibility with other tooling
- It lets you run `allfontsgen` in the build phase and copy to `$out` in the install phase
- It lets you add script dependencies such as `x2t`, `allfontsgen`, etc... to `nativeBuildInputs`
