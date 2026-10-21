From: "GrahamDennis" <GrahamDennis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s2geometry: 0.12.0 -> 0.14.0
Date: Wed, 21 Oct 2026 02:14:48 +0000
Message-ID: <576645.rc4332340478@nixpkgs.nixlore.dev>
In-Reply-To: <576645.patch.6a5138a74c29@nixpkgs.nixlore.dev>
References: <576645@nixpkgs.nixlore.dev> <576645.patch.6a5138a74c29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576645#discussion_r4332340478
X-GitHub-Login: GrahamDennis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/s2/s2geometry/package.nix b/pkgs/by-name/s2/s2geometry/package.nix
> @@ -29,18 +31,31 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    (abseil-cpp_202508.override { inherit cxxStandard; })
>    ];
>  
> +  doCheck = true;
> +
> +  # Only installed when tests are built; keep the output independent of doCheck.
> +  postInstall = lib.optionalString finalAttrs.finalPackage.doCheck ''
> +    rm $out/lib/libs2testing.a

This was previously not included when doCheck was false, so this ensures that the libs2testing library isn't added as a result of running the tests.
