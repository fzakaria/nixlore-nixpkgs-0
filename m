From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexer: init 1.0.7
Date: Sat, 25 Apr 2026 22:18:36 +0000
Message-ID: <513472.rc3142656852@nixpkgs.nixlore.dev>
In-Reply-To: <513472.patch.cd42b3b3c365@nixpkgs.nixlore.dev>
References: <513472@nixpkgs.nixlore.dev> <513472.patch.cd42b3b3c365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513472#discussion_r3142656852
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hexer/package.nix b/pkgs/by-name/he/hexer/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  };
> +
> +  buildInputs = [
> +    ncurses
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace Makefile --replace "-lcurses" "-lncurses"

```suggestion
    substituteInPlace Makefile --replace-fail "-lcurses" "-lncurses"
```

So it won't fail silently.
