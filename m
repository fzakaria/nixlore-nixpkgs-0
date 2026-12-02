From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fsharplint: 0.27.0 -> 0.27.2
Date: Wed, 02 Dec 2026 05:16:41 +0000
Message-ID: <596113.rc4765076459@nixpkgs.nixlore.dev>
In-Reply-To: <596113.patch.df6ab7772d91@nixpkgs.nixlore.dev>
References: <596113@nixpkgs.nixlore.dev> <596113.patch.df6ab7772d91@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596113#discussion_r4765076459
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fs/fsharplint/package.nix b/pkgs/by-name/fs/fsharplint/package.nix
> @@ -1,15 +1,17 @@
> [...]
>    nugetName = "dotnet-fsharplint";
> -  version = "0.27.0";
> +  version = "0.27.2";
>    executables = "dotnet-fsharplint";
> -  nugetHash = "sha256-VXgCDoQad1p8K1zyw4ZynqwX8UB7F6NLXh13DafzYGw=";
> -  useDotnetFromEnv = true;
> +  dotnet-sdk = dotnetCorePackages.sdk_10_0;
> +  dotnet-runtime = dotnetCorePackages.runtime_10_0;

I think this needs to be an SDK. From [the docs][1]

> `dotnet-runtime` is set to `dotnet-sdk` by default. When changing this, remember that .NET tools fetched from NuGet require an SDK.

[1]: https://nixos.org/manual/nixpkgs/unstable/#packaging-dotnet-global-tools
