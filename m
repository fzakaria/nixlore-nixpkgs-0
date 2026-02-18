From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pfsshell: 1.1.1 -> 1.1.1-unstable-2025-07-13
Date: Wed, 18 Feb 2026 21:59:18 +0000
Message-ID: <465645.rc2824665415@nixpkgs.nixlore.dev>
In-Reply-To: <465645.patch.10b726cf79d7@nixpkgs.nixlore.dev>
References: <465645@nixpkgs.nixlore.dev> <465645.patch.10b726cf79d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465645#discussion_r2824665415
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pf/pfsshell/package.nix b/pkgs/by-name/pf/pfsshell/package.nix
> @@ -1,30 +1,34 @@
> [...]
>      ninja
> +    pkg-config
>    ];
>  
> -  # Build errors since 1.1.1 when format hardening is enabled:
> -  #   cc1: error: '-Wformat-security' ignored without '-Wformat' [-Werror=format-security]
> -  hardeningDisable = [ "format" ];
> +  mesonFlags = [ "-Denable_pfsfuse=true" ];

```suggestion
  mesonFlags = [ (lib.mesonBool "enable_pfsfuse" true) ];
```
