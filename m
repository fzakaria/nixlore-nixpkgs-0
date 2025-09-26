From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] distcc: Add darwin as a platform
Date: Fri, 26 Sep 2025 22:55:37 +0000
Message-ID: <426957.rc2383631931@nixpkgs.nixlore.dev>
In-Reply-To: <426957.patch.dae43f1d7860@nixpkgs.nixlore.dev>
References: <426957@nixpkgs.nixlore.dev> <426957.patch.dae43f1d7860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426957#discussion_r2383631931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/distcc/default.nix b/pkgs/development/tools/misc/distcc/default.nix
> @@ -100,10 +100,10 @@ let
> [...]
>        description = "Fast, free distributed C/C++ compiler";
>        homepage = "http://distcc.org";
> -      license = "GPL";
> +      license = lib.licenses.gpl2Only;
>  
> -      platforms = lib.platforms.linux;
> -      maintainers = with lib.maintainers; [ anderspapitto ];
> +      platforms = lib.platforms.linux ++ [ "aarch64-darwin" ];

This also works on x86_64-darwin

```suggestion
      platforms = lib.platforms.linux ++ lib.platforms.darwin;
```
