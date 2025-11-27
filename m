From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add libguestfs appliance nixos
Date: Thu, 27 Nov 2025 19:53:12 +0000
Message-ID: <465581.rc2569870770@nixpkgs.nixlore.dev>
In-Reply-To: <465581.patch.719c6079319b@nixpkgs.nixlore.dev>
References: <465581@nixpkgs.nixlore.dev> <465581.patch.719c6079319b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465581#discussion_r2569870770
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libguestfs/package.nix b/pkgs/by-name/li/libguestfs/package.nix
> @@ -155,31 +152,79 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    list-filesystems
> -    EOF
> -
> -    runHook postInstallCheck
> -  '';
> +  passthru = {
> +    # helper function that allows updating the appliance without needing to recompile libguestfs
> +    withApplianceWrapper =

Regarding avoiding rebuilding `libguestfs` when the fixed appliance is updated/modified.

Wrapper that set `LIBGUESTFS_PATH` will not propagate this information to any dependent packages.
Binaries from `libguestfs-with-appliance` work but anything from `guestfs-tools`or `virt-v2v` will no longer work like they do today (regression). 

For that reason I did made a PR in the past that patched `GUESTFS_DEFAULT_PATH` inside `libguestfs.so.0`  #345999 .
That PR was left unreviewed and in the end rebuilding did not bother me too much so closed that PR.
