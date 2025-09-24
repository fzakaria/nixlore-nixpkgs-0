From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] cygwin: add as a cross-compilation target, and get hello to build
Date: Wed, 24 Sep 2025 14:42:00 +0000
Message-ID: <444470.rc2376045643@nixpkgs.nixlore.dev>
In-Reply-To: <444470.patch.a91a232d1077@nixpkgs.nixlore.dev>
References: <444470@nixpkgs.nixlore.dev> <444470.patch.a91a232d1077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444470#discussion_r2376045643
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cocom-tool-set/package.nix b/pkgs/by-name/co/cocom-tool-set/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +
> +  strictDeps = true;
> +
> +  nativeBuildInputs = [
> +    autoconf
> +    automake
> +    bison
> +  ];

I think this is the syntax
```suggestion
  autoreconfFlags = "REGEX";
  preConfigure = ''
    cd REGEX
    autoreconf
    cd ..
  '';

  strictDeps = true;

  nativeBuildInputs = [
   autoreconfHook
    bison
  ];
```
