From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgschema: build in sandbox
Date: Wed, 16 Sep 2026 13:39:28 +0000
Message-ID: <560683.rc4026679372@nixpkgs.nixlore.dev>
In-Reply-To: <560683.patch.a44863928ae3@nixpkgs.nixlore.dev>
References: <560683@nixpkgs.nixlore.dev> <560683.patch.a44863928ae3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560683#discussion_r4026679372
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pg/pgschema/package.nix b/pkgs/by-name/pg/pgschema/package.nix
> @@ -33,11 +34,15 @@ buildGoModule (finalAttrs: {
>      "github.com/pgplex/pgschema/internal/postgres.binariesPath=${postgresql}"
>    ];
>  
> +  # Tests fail in sandbox on darwin, with:
> +  # Could not create shared memory segment: Cannot allocate memory
> +  # Failed system call was shmget(key=18446744072262306125, size=56, 03600)
> +  doCheck = stdenv.hostPlatform.isLinux;

```suggestion
  doCheck = !stdenv.hostPlatform.isDarwin;
```
