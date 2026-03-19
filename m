From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages.fetchNupkg: use patchcil in avalonia.x11 override and add more libs
Date: Thu, 19 Mar 2026 01:31:35 +0000
Message-ID: <500511.rc2957200525@nixpkgs.nixlore.dev>
In-Reply-To: <500511.rc2942931715@nixpkgs.nixlore.dev>
References: <500511@nixpkgs.nixlore.dev> <500511.rc2942931715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500511#discussion_r2957200525
X-GitHub-Login: GGG-KILLER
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

Is it special cased or is it because it's in the needed libraries of the .NET host though?

Although pedantic-ness aside, it is something that I'll do in an update when I have time, however it'd be nice to have some kind of confirmation that this will always be the case (e.g. in the source-built version that doesn't have patchelf to set the RPATH).
