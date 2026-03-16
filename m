From: "luna-the-tuna" <luna-the-tuna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-functions-core-tools: use runtime packages from sdk
Date: Mon, 16 Mar 2026 09:08:32 +0000
Message-ID: <500220.rc2939029036@nixpkgs.nixlore.dev>
In-Reply-To: <500220.patch.d471cf5bd7c0@nixpkgs.nixlore.dev>
References: <500220@nixpkgs.nixlore.dev> <500220.patch.d471cf5bd7c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500220#discussion_r2939029036
X-GitHub-Login: luna-the-tuna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-functions-core-tools/package.nix b/pkgs/by-name/az/azure-functions-core-tools/package.nix
> @@ -30,7 +30,16 @@ buildDotnetModule {
> [...]
> +      (dotnetCorePackages.combinePackages [
> +        dotnetCorePackages.sdk_9_0
> +        dotnetCorePackages.sdk_8_0
> +      ])
> +      packages
> +      targetPackages
> +      ;
> +  };

The build also seems to work with:

```nix
dotnet-sdk = dotnetCorePackages.combinePackages [
  dotnetCorePackages.sdk_8_0
  dotnetCorePackages.sdk_9_0
  dotnetCorePackages.sdk_10_0
];
```

Which also requires setting `dotnet-runtime` to `dotnetCorePackages.runtime_10_0` explicitly but it does seem like a cleaner solution. Although I haven't really done much .NET work on Nix before, so feel free to let me know if there are benefits to doing it this way instead 🙂
