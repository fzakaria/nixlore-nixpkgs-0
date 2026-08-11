From: "antoineco" <antoineco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hunk: move skills to `$out/share/skills/hunk`
Date: Tue, 11 Aug 2026 07:38:08 +0000
Message-ID: <551371.rc3756077009@nixpkgs.nixlore.dev>
In-Reply-To: <551371.patch.89a98a8f7a81@nixpkgs.nixlore.dev>
References: <551371@nixpkgs.nixlore.dev> <551371.patch.89a98a8f7a81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551371#discussion_r3756077009
X-GitHub-Login: antoineco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hunk/package.nix b/pkgs/by-name/hu/hunk/package.nix
> @@ -100,9 +110,8 @@ stdenv.mkDerivation {
>      runHook preInstall
>  
>      install -Dm755 hunk $out/bin/hunk
> -    mkdir -p $out/share/hunk
> -    cp -R skills $out/share/hunk/skills
> -    ln -s share/hunk/skills $out/skills
> +    mkdir -p $out/share/$pname
> +    cp -R skills $out/share/$pname/skills

This is not the order that got the largest consensus in the issue you referenced, or did I miss something?

```suggestion
    cp -R skills $out/share/skills/$pname
```
