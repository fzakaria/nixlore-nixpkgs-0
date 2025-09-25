From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] {python3packages.py,}meshlab: 2023.12 -> 2025.07 + use system dependencies , and update dependencies
Date: Thu, 25 Sep 2025 07:46:32 +0000
Message-ID: <445078.rc2378084385@nixpkgs.nixlore.dev>
In-Reply-To: <445078.patch.33f715cfc8a6@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev> <445078.patch.33f715cfc8a6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078#discussion_r2378084385
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vclab-nexus/package.nix b/pkgs/by-name/vc/vclab-nexus/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +    libsForQt5.qtbase
> +    vcg
> +  ]
> +  ++ lib.optionals stdenv.cc.isClang [
> +    llvmPackages.openmp
> +  ];
> +
> +  cmakeFlags = lib.optional stdenv.hostPlatform.isDarwin (lib.cmakeBool "BUILD_NXS_VIEW" false);

```suggestion
  cmakeFlags = [
    (lib.cmakeBool "BUILD_NXS_VIEW" (!stdenv.hostPlatform.isDarwin)
  ];
```
maybe?
