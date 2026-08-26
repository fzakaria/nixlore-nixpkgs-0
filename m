From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpqxx: build with cmake
Date: Wed, 26 Aug 2026 15:19:24 +0000
Message-ID: <556732.rc3864228529@nixpkgs.nixlore.dev>
In-Reply-To: <556732.patch.3d4232b4215c@nixpkgs.nixlore.dev>
References: <556732@nixpkgs.nixlore.dev> <556732.patch.3d4232b4215c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556732#discussion_r3864228529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libpqxx/package.nix b/pkgs/by-name/li/libpqxx/package.nix
> @@ -26,53 +26,60 @@
> [...]
> +  ];
>  
> -    patchShebangs ./tools/splitconfig.py
> -    # Needed for autoreconfHook
> -    patchShebangs tools/*.py
> +  postInstall = ''
> +    # cmake somehow messes up that file so make it manually
> +    substitute $src/libpqxx.pc.in $out/lib/pkgconfig/libpqxx.pc \

```suggestion
    substitute libpqxx.pc.in $out/lib/pkgconfig/libpqxx.pc \
```
We do not want to skip patches
