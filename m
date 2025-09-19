From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mvnd: 1.0.2 -> 1.0.3
Date: Fri, 19 Sep 2025 17:43:07 +0000
Message-ID: <444164.rc2363902850@nixpkgs.nixlore.dev>
In-Reply-To: <444164.patch.db173f4a35bd@nixpkgs.nixlore.dev>
References: <444164@nixpkgs.nixlore.dev> <444164.patch.db173f4a35bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444164#discussion_r2363902850
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mv/mvnd/package.nix b/pkgs/by-name/mv/mvnd/package.nix
> @@ -44,22 +43,22 @@ maven.buildMavenPackage rec {
> [...]
> -    "-Pnative"
> -    # propagate linker args required by the darwin build
> -    # see `buildGraalvmNativeImage`
> -    ''-Dgraalvm-native-static-opt="-H:-CheckToolchain $(export -p | sed -n 's/^declare -x \([^=]\+\)=.*$/ -E\1/p' | tr -d \\n)"''
> -  ];
> +      "-Pnative"
> +    ]
> +    ++ lib.optional stdenv.hostPlatform.isDarwin "-DbuildArgs=-H:-CheckToolchain" # see `buildGraalvmNativeImage`

```suggestion
    ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # see `buildGraalvmNativeImage`
      "-DbuildArgs=-H:-CheckToolchain"
    ]
```
Prefer using `lib.optionals`.
