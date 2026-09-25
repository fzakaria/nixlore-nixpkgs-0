From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages_{8..11}: add support for cross compilation
Date: Fri, 25 Sep 2026 22:33:28 +0000
Message-ID: <564606.rc4109155731@nixpkgs.nixlore.dev>
In-Reply-To: <564606.patch.14f433c5825b@nixpkgs.nixlore.dev>
References: <564606@nixpkgs.nixlore.dev> <564606.patch.14f433c5825b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564606#discussion_r4109155731
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/source/vmr.nix b/pkgs/development/compilers/dotnet/source/vmr.nix
> @@ -441,11 +465,15 @@ stdenv.mkDerivation {
> [...]
>    ++ lib.optionals (version == "11.0.0-preview.2") [
>      "--branding"
>      "repodefault "
> +  ]
> +  ++ lib.optionals (!lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) [
> +    "--arch"
> +    hostArch
>    ];

For .NET 8 and 9 cross builds, `--arch` gets passed through to MSBuild and fails with `MSB1001: Unknown switch`. These versions need the MSBuild properties instead.
