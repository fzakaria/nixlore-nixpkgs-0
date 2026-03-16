From: "luna-the-tuna" <luna-the-tuna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] azure-functions-core-tools: use runtime packages from sdk
Date: Mon, 16 Mar 2026 13:39:06 +0000
Message-ID: <500220.rc2940447315@nixpkgs.nixlore.dev>
In-Reply-To: <500220.rc2939029036@nixpkgs.nixlore.dev>
References: <500220@nixpkgs.nixlore.dev> <500220.rc2939029036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500220#discussion_r2940447315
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

Ah, yeah, makes sense. I agree it looks a bit unintuitive, which is why I asked, but yours is definitely the better solution in that case.
