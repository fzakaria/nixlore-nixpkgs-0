From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add libguestfs appliance nixos
Date: Fri, 28 Nov 2025 06:42:13 +0000
Message-ID: <465581.rc2570613476@nixpkgs.nixlore.dev>
In-Reply-To: <465581.rc2569870770@nixpkgs.nixlore.dev>
References: <465581@nixpkgs.nixlore.dev> <465581.rc2569870770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465581#discussion_r2570613476
X-GitHub-Login: thefossguy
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

I see. I will revert my wrapper-related changes then.
