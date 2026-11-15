From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _4ti2: fix static builds
Date: Sun, 15 Nov 2026 17:28:59 +0000
Message-ID: <585571.rc4579414575@nixpkgs.nixlore.dev>
In-Reply-To: <585571.patch.e9a9a4dd9b43@nixpkgs.nixlore.dev>
References: <585571@nixpkgs.nixlore.dev> <585571.patch.e9a9a4dd9b43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585571#discussion_r4579414575
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/_4/_4ti2/package.nix b/pkgs/by-name/_4/_4ti2/package.nix
> @@ -33,6 +33,12 @@ stdenv.mkDerivation (finalAttrs: {
>        --replace-fail "CHECK_TRAPV" ""
>    '';
>  
> +  # passing --build messes with static builds
> +  configurePlatforms = [
> +    "host"
> +    "target"
> +  ];

```suggestion
  configurePlatforms = [ ];
```

does 4ti2 care about the target platform?
