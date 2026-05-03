From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack: 3.6.7 -> 5.0.0
Date: Sun, 03 May 2026 06:31:35 +0000
Message-ID: <516017.rc3177729595@nixpkgs.nixlore.dev>
In-Reply-To: <516017.rc3177714525@nixpkgs.nixlore.dev>
References: <516017@nixpkgs.nixlore.dev> <516017.rc3177714525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516017#discussion_r3177729595
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nethack/package.nix b/pkgs/by-name/ne/nethack/package.nix
> @@ -164,8 +146,19 @@ stdenvUsed.mkDerivation (finalAttrs: {
>      popd
>    '';
>  
> -  # https://github.com/NixOS/nixpkgs/issues/294751
> -  enableParallelBuilding = false;
> +  preBuild =
> +    let
> +      lua548 = fetchurl {

In theory yes, but the fetching and building of Lua seems to be quite entangled with the rest of the NetHack-specific build—I think patching all that out would add unnecessary complexity, especially since it's unlikely the embedded Lua interpreter will ever run into issues due to not being "nix-aware".
