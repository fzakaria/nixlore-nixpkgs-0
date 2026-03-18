From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musicfree-desktop: init at 0.0.8
Date: Wed, 18 Mar 2026 14:18:56 +0000
Message-ID: <427080.rc2953774923@nixpkgs.nixlore.dev>
In-Reply-To: <427080.patch.ed573515f5d7@nixpkgs.nixlore.dev>
References: <427080@nixpkgs.nixlore.dev> <427080.patch.ed573515f5d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427080#discussion_r2953774923
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musicfree-desktop/package.nix b/pkgs/by-name/mu/musicfree-desktop/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +
> +    phome=$out/lib/node_modules/musicfree-desktop
> +    mkdir -p $(dirname $phome)
> +    cp -ar $build_dir/resources/app $phome
> +    cp -ar $build_dir/resources/res $phome
> +    find $phome/node_modules -type f -executable -exec remove-references-to -t ${nodejs} '{}' \;
> +
> +    makeWrapper ${lib.getExe electron} $out/bin/${finalAttrs.meta.mainProgram} \

```suggestion
    makeWrapper ${lib.getExe electron} $out/bin/MusicFree \
```
