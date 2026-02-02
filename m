From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] abc-verifier: 0.55 -> 0.61
Date: Mon, 02 Feb 2026 12:53:38 +0000
Message-ID: <482629.rc2754193534@nixpkgs.nixlore.dev>
In-Reply-To: <482629.patch.194603aacb61@nixpkgs.nixlore.dev>
References: <482629@nixpkgs.nixlore.dev> <482629.patch.194603aacb61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482629#discussion_r2754193534
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ab/abc-verifier/package.nix b/pkgs/by-name/ab/abc-verifier/package.nix
> @@ -8,18 +8,23 @@
> [...]
>  
>    nativeBuildInputs = [ cmake ];
>    buildInputs = [ readline ];
>  
> +  # This prevents CMake from trying to download googletest during the build
> +  cmakeFlags = [
> +    "-DABC_SKIP_TESTS=ON"
> +  ];

```suggestion
  cmakeFlags = [
    # This prevents CMake from trying to download googletest during the build
    (lib.cmakeBool "ABC_SKIP_TESTS" true)
  ];
```

Couldn't we patch the cmake files to inject our `googletest` instead? Or inject the pre-fetch sources at least?
