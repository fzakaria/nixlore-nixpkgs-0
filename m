From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-init: read required data from boot.json
Date: Thu, 08 Jan 2026 22:06:48 +0000
Message-ID: <473273.rc2674068147@nixpkgs.nixlore.dev>
In-Reply-To: <473273.rc2645731171@nixpkgs.nixlore.dev>
References: <473273@nixpkgs.nixlore.dev> <473273.rc2645731171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473273#discussion_r2674068147
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -33,18 +33,35 @@ let
> [...]
>  
>      echo -n "systemd ${toString config.systemd.package.interfaceVersion}" > $out/init-interface-version
>      echo -n "$nixosLabel" > $out/nixos-version
>      echo -n "${config.boot.kernelPackages.stdenv.hostPlatform.system}" > $out/system
>  
> +    # Copy the file to avoid needing to do another fork in initrd to canonicalise the path
> +    cp "${
> +      pkgs.writers.writeJSON "nixos-metadata.json" (

I think I prefer option 2. I don't really see a downside besides making nixos-init depend on bootspec. We just need to validate that this doesn't pull in unwanted dependencies into the closure.

We can then use the experience we gain from this for a proper v2 of the bootspec. IMO that's not super important though.
