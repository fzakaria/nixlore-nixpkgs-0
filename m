From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vulkan-tools: Fix build of vkcube
Date: Fri, 01 Aug 2025 14:17:12 +0000
Message-ID: <429720.rc2248105808@nixpkgs.nixlore.dev>
In-Reply-To: <429720.patch.99260d551025@nixpkgs.nixlore.dev>
References: <429720@nixpkgs.nixlore.dev> <429720.patch.99260d551025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429720#discussion_r2248105808
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vulkan-tools/package.nix b/pkgs/by-name/vu/vulkan-tools/package.nix
> @@ -33,7 +34,15 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  patches = [ ./wayland-scanner.patch ];
> +  patches = [
> +    ./wayland-scanner.patch
> +    # Fixes build of vkcube
> +    (fetchpatch {
> +      name = "remove-pkg-config-lib-names.patch";
> +      url = "https://patch-diff.githubusercontent.com/raw/KhronosGroup/Vulkan-Tools/pull/1134.patch";

```suggestion
      url = "https://github.com/KhronosGroup/Vulkan-Tools/commit/105d6c1fede00c3a9055e5a531ebf3d99bac406e.patch";
```
