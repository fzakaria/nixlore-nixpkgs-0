From: "lostmsu" <lostmsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.clr-loader: 0.2.7.post0 -> 0.2.10
Date: Sun, 15 Feb 2026 23:22:53 +0000
Message-ID: <490215.rc2810094578@nixpkgs.nixlore.dev>
In-Reply-To: <490215.rc2807574391@nixpkgs.nixlore.dev>
References: <490215@nixpkgs.nixlore.dev> <490215.rc2807574391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490215#discussion_r2810094578
X-GitHub-Login: lostmsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clr-loader/default.nix b/pkgs/development/python-modules/clr-loader/default.nix
> @@ -49,20 +51,20 @@ buildPythonPackage {
> [...]
>    nativeBuildInputs = [
>      setuptools
>      setuptools-scm
>      wheel
>      dotnetCorePackages.sdk_8_0
> -  ];
> +  ]
> +  ++ dotnetCorePackages.sdk_8_0.packages;

What's the error? In https://github.com/NixOS/nixpkgs/pull/486605 I am building with .NET 10 + a couple of patches, but I use regular `buildInputs`. You might want to just remove the `Microsoft.AspNetCore.App.Ref` from explicit deps. Any `.Ref` framework.
