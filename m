From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slacky: 0.0.5 -> 0.0.6, add electron ozone flags
Date: Fri, 18 Jul 2025 22:00:33 +0000
Message-ID: <426352.rc2216975804@nixpkgs.nixlore.dev>
In-Reply-To: <426352.patch.38078d86e0da@nixpkgs.nixlore.dev>
References: <426352@nixpkgs.nixlore.dev> <426352.patch.38078d86e0da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426352#discussion_r2216975804
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slacky/package.nix b/pkgs/by-name/sl/slacky/package.nix
> @@ -32,7 +41,8 @@ buildNpmPackage (finalAttrs: {
>    postInstall = ''
>      mkdir -p $out/share/icons
>      ln -s $out/lib/node_modules/slacky/build/icons/icon.png $out/share/icons/slacky.png
> -    makeWrapper ${electron}/bin/electron $out/bin/slacky \
> +    makeWrapper ${lib.getExe electron}/bin/electron $out/bin/slacky \

```suggestion
    makeWrapper ${lib.getExe electron} $out/bin/slacky \
```
