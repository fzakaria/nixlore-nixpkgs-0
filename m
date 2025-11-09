From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shadow: Patch comments and tests
Date: Sun, 09 Nov 2025 18:16:50 +0000
Message-ID: <458284.rc2508234267@nixpkgs.nixlore.dev>
In-Reply-To: <458284.patch.8b161e7479c9@nixpkgs.nixlore.dev>
References: <458284@nixpkgs.nixlore.dev> <458284.patch.8b161e7479c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458284#discussion_r2508234267
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadow/package.nix b/pkgs/by-name/sh/shadow/package.nix
> @@ -68,10 +69,17 @@ stdenv.mkDerivation rec {
> [...]
>  
>    patches = [
> +    # Don't set $PATH to /bin:/usr/bin but inherit the $PATH of the caller.
>      ./keep-path.patch
>      # Obtain XML resources from XML catalog (patch adapted from gtk-doc)
>      ./respect-xml-catalog-files-var.patch
> +    # Avoid a chown during install to fix installation with tcb enabled
> +    # Would have to be done as part of the NixOS modules,

This *is* already being done, so the comment probably should not say "would have to": https://github.com/NixOS/nixpkgs/blob/ffd468f28a017658c0bee3284b18180da2677b66/nixos/modules/programs/shadow.nix#L273
the shadow module does set up the wrapper for `passwd`. It does not set it as group `shadow`, but it is being installed with the bits.
