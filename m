From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pgpool: 4.6.4 -> 4.7.1
Date: Mon, 09 Mar 2026 22:59:46 +0000
Message-ID: <484902.rc2908373134@nixpkgs.nixlore.dev>
In-Reply-To: <484902.patch.79dc1d6805c2@nixpkgs.nixlore.dev>
References: <484902@nixpkgs.nixlore.dev> <484902.patch.79dc1d6805c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484902#discussion_r2908373134
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pgpool/package.nix b/pkgs/by-name/pg/pgpool/package.nix
> @@ -1,58 +1,97 @@
> [...]
>  
> +  patches = lib.optionals (stdenv.hostPlatform.isDarwin) [
> +    # Build checks for strlcpy being available in the system, but doesn't
> +    # actually exclude its own copy from being built
> +    ./darwin-strlcpy.patch
> +    # Fix strchrnul not available on Darwin
> +    ./darwin-strchrnul.patch
> +  ];

```suggestion
  patches = lib.optionals stdenv.hostPlatform.isDarwin [
    # Build checks for strlcpy being available in the system, but doesn't
    # actually exclude its own copy from being built
    ./darwin-strlcpy.patch
    # Fix strchrnul not available on Darwin
    ./darwin-strchrnul.patch
  ];
```

Can we make those patches unconditional so that someone on Linux will notice when they broke?
