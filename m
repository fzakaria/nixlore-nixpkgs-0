From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c-ascii-render: init at 0-unstable-2025-11-18
Date: Tue, 30 Dec 2025 23:45:52 +0000
Message-ID: <463627.rc2654319778@nixpkgs.nixlore.dev>
In-Reply-To: <463627.patch.55c333d65878@nixpkgs.nixlore.dev>
References: <463627@nixpkgs.nixlore.dev> <463627.patch.55c333d65878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463627#discussion_r2654319778
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/c-/c-ascii-render/package.nix b/pkgs/by-name/c-/c-ascii-render/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = "c1894b50488c6ba75e33734d6b3d4a3397ac1fb5";
> +    hash = "sha256-sqGKUbv8OCWAs7Rxe2H6+xHQJivBkGM7K13GdNuPVd8=";
> +  };
> +
> +  env.NIX_CFLAGS_COMPILE = "-Wno-error";
> +
> +  postPatch = ''
> +    substituteInPlace Makefile \

```suggestion
    substituteInPlace Makefile \
      --replace-fail "CC = gcc" "CC = ${stdenv.cc.targetPrefix}cc" \
```
