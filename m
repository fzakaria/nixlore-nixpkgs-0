From: "0xda157" <0xda157@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slacky: a few fixes
Date: Fri, 18 Jul 2025 19:10:06 +0000
Message-ID: <426438.rc2216761131@nixpkgs.nixlore.dev>
In-Reply-To: <426438.patch.1bd7d1f8ca5e@nixpkgs.nixlore.dev>
References: <426438@nixpkgs.nixlore.dev> <426438.patch.1bd7d1f8ca5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426438#discussion_r2216761131
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sl/slacky/package.nix b/pkgs/by-name/sl/slacky/package.nix
> @@ -61,7 +61,7 @@ buildNpmPackage (finalAttrs: {
>      changelog = "https://github.com/andirsun/Slacky/releases/tag/v${finalAttrs.version}";
>      license = lib.licenses.mit;
>      maintainers = with lib.maintainers; [ awwpotato ];
> -    platforms = [ "aarch64-linux" ];
> +    platforms = lib.platforms.all;

this defiantly isn't right, electron is only supported on linux 
```suggestion
    platforms = lib.platforms.linux;
```
