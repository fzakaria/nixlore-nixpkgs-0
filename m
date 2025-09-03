From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mado: init at 0.3.0
Date: Wed, 03 Sep 2025 10:12:26 +0000
Message-ID: <439569.rc2318486706@nixpkgs.nixlore.dev>
In-Reply-To: <439569.patch.2255d0e133c7@nixpkgs.nixlore.dev>
References: <439569@nixpkgs.nixlore.dev> <439569.patch.2255d0e133c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439569#discussion_r2318486706
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/mado/package.nix b/pkgs/by-name/ma/mado/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    rust-jemalloc-sys
> +  ];
> +
> +  env = {
> +    RUSTONIG_SYSTEM_LIBONIG = true;
> +  };
> +
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform)  ''
```
