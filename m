From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Mon, 22 Sep 2025 18:07:17 +0000
Message-ID: <444470.rc2369696466@nixpkgs.nixlore.dev>
In-Reply-To: <444470.patch.a91a232d1077@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.patch.a91a232d1077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2369696466
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cocom-tool-set/package.nix b/pkgs/by-name/co/cocom-tool-set/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  '';
> +
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    "-Wno-error=implicit-int"
> +    "-Wno-error=implicit-function-declaration"
> +  ];
> +
> +  nativeBuildInputs = [ bison ];

```suggestion
  strictDeps = true;
  nativeBuildInputs = [ bison ];
```
