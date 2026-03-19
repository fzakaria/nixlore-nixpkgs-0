From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages.fetchNupkg: use patchcil in avalonia.x11 override and add more libs
Date: Thu, 19 Mar 2026 01:27:29 +0000
Message-ID: <500511.rc2957185209@nixpkgs.nixlore.dev>
In-Reply-To: <500511.rc2942927090@nixpkgs.nixlore.dev>
References: <500511@nixpkgs.nixlore.dev> <500511.rc2942927090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500511#discussion_r2957185209
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
> @@ -54,12 +61,25 @@
> [...]
> +          libxi
> +          libxrandr
> +          gtk3
> +          libGL
> +          vulkan-loader
> +        ];
> +
> +        autoPatchcilRuntimeId = dotnetCorePackages.systemToDotnetRid stdenv.hostPlatform.system;

I couldn't think of a way to do so without replicating `dotnetCorePackages.systemToDotnetRid` in bash unfortunately.

But if you have any ideas I'm open to them
