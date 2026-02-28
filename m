From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/packages-info: pre-evaluate output paths
Date: Sat, 28 Feb 2026 14:53:43 +0000
Message-ID: <487944.rc2867540254@nixpkgs.nixlore.dev>
In-Reply-To: <487944.patch.5ad5c714395c@nixpkgs.nixlore.dev>
References: <487944@nixpkgs.nixlore.dev> <487944.patch.5ad5c714395c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487944#discussion_r2867540254
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/packages-info.nix b/pkgs/top-level/packages-info.nix
> @@ -1,10 +1,29 @@
> [...]
>  
>  let
> -  pkgs = import ../.. { config = import ./packages-config.nix; };
> +  pkgsSystems =
> +    if builtins.all (v: v != builtins.currentSystem) supportedSystems then
> +      supportedSystems ++ [ builtins.currentSystem ]
> +    else
> +      supportedSystems;

Would this flow more readably if the if was flipped?


```suggestion
    if builtins.elem builtins.currentSystem supportedSystems then
      supportedSystems 
    else
      supportedSystems ++ [ builtins.currentSystem ];
```
