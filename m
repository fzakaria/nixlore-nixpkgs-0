From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnetCorePackages.fetchNupkg: use patchcil in avalonia.x11 override and add more libs
Date: Mon, 16 Mar 2026 20:56:08 +0000
Message-ID: <500511.rc2942931715@nixpkgs.nixlore.dev>
In-Reply-To: <500511.patch.fe1475054aac@nixpkgs.nixlore.dev>
References: <500511@nixpkgs.nixlore.dev> <500511.patch.fe1475054aac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500511#discussion_r2942931715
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

@GGG-KILLER `libc` as a library name is special cased by .NET runtimes, so it should probably be ignored by default?
