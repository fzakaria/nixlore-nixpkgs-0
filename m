From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexer: init 1.0.7
Date: Sun, 26 Apr 2026 06:02:27 +0000
Message-ID: <513472.rc3143063639@nixpkgs.nixlore.dev>
In-Reply-To: <513472.patch.cd42b3b3c365@nixpkgs.nixlore.dev>
References: <513472@nixpkgs.nixlore.dev> <513472.patch.cd42b3b3c365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513472#discussion_r3143063639
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/hexer/package.nix b/pkgs/by-name/he/hexer/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  postPatch = ''
> +    substituteInPlace Makefile --replace-fail "-lcurses" "-lncurses"
> +  '';
> +
> +  makeFlags = [
> +    "PREFIX="
> +    "DESTDIR=$(out)"
> +  ];

I think generally we want something like:


```suggestion
  makeFlags = [
    "PREFIX=$(out)"
    "DESTDIR="
  ];
```
