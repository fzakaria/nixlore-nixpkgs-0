From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: add CPE parts
Date: Sun, 27 Sep 2026 12:02:15 +0000
Message-ID: <567438.rc4115258905@nixpkgs.nixlore.dev>
In-Reply-To: <567438.patch.62a09d5a5070@nixpkgs.nixlore.dev>
References: <567438@nixpkgs.nixlore.dev> <567438.patch.62a09d5a5070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567438#discussion_r4115258905
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prismlauncher/package.nix b/pkgs/by-name/pr/prismlauncher/package.nix
> @@ -144,5 +144,9 @@ symlinkJoin {
>        mainProgram
>        platforms
>        ;
> +
> +    identifiers.cpeParts = lib.meta.cpeFullVersionWithVendor "prismlauncher" finalAttrs.version // {
> +      product = "prism_launcher";
> +    };

```suggestion

    identifiers = {
      inherit (prismlauncher'.meta.identifiers) cpeParts;
    };
```
Why not like this?
