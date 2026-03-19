From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages.fetchNupkg: use patchcil in avalonia.x11 override and add more libs
Date: Thu, 19 Mar 2026 08:45:05 +0000
Message-ID: <500511.rc2958615334@nixpkgs.nixlore.dev>
In-Reply-To: <500511.rc2942931715@nixpkgs.nixlore.dev>
References: <500511@nixpkgs.nixlore.dev> <500511.rc2942931715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500511#discussion_r2958615334
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix b/pkgs/build-support/dotnet/fetch-nupkg/overrides.nix
> @@ -54,12 +61,25 @@
> [...]
> +          gtk3
> +          libGL
> +          vulkan-loader
> +        ];
> +
> +        autoPatchcilRuntimeId = dotnetCorePackages.systemToDotnetRid stdenv.hostPlatform.system;
> +        autoPatchcilIgnoreMissingDeps = [
> +          "libc"

> Is it special cased or is it because it's in the needed libraries of the .NET host though?

Kinda both: https://github.com/dotnet/runtime/blob/12cdada8d6a5d342c3d0647b3c2f5b1d36c08821/src/coreclr/pal/src/loader/module.cpp#L488
It rewrites "libc" name into a platform specific name, but still relies on the host having it.
