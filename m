From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-functions-core-tools: use runtime packages from sdk
Date: Mon, 16 Mar 2026 12:19:43 +0000
Message-ID: <500220.rc2940016478@nixpkgs.nixlore.dev>
In-Reply-To: <500220.rc2939029036@nixpkgs.nixlore.dev>
References: <500220@nixpkgs.nixlore.dev> <500220.rc2939029036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500220#discussion_r2940016478
X-GitHub-Login: corngood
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

The difference is that it will build a composite dotnet root that has all of the 8/9/10 SDKs, and all the runtime packages from all of them.

What the PR does is use only the 10 SDK, and the runtime packages from 8+9.  Both would work, but the PR method should result in a smaller build closure.

We could benefit from a more intuitive method of picking runtime packages.
