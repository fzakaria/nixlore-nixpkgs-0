From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctest: fix static build
Date: Sat, 08 Nov 2025 08:11:01 +0000
Message-ID: <455309.rc2506395231@nixpkgs.nixlore.dev>
In-Reply-To: <455309.patch.7b4aed5b3948@nixpkgs.nixlore.dev>
References: <455309@nixpkgs.nixlore.dev> <455309.patch.7b4aed5b3948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455309#discussion_r2506395231
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doctest/package.nix b/pkgs/by-name/do/doctest/package.nix
> @@ -29,6 +29,10 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ cmake ];
>  
> +  cmakeFlags = lib.optionals stdenv.hostPlatform.isStatic [
> +    (lib.cmakeBool "DOCTEST_WITH_TESTS" false)
> +  ];
> +
>    doCheck = true;

```suggestion
  cmakeFlags = [
    (lib.cmakeBool "DOCTEST_WITH_TESTS" finalAttrs.finalPackage.doCheck)
  ];

  doCheck = !stdenv.hostPlatform.isStatic;
```

Like this?
