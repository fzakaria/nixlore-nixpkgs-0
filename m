From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-init: read required data from boot.json
Date: Thu, 25 Dec 2025 09:57:15 +0000
Message-ID: <473273.rc2646814874@nixpkgs.nixlore.dev>
In-Reply-To: <473273.rc2645731171@nixpkgs.nixlore.dev>
References: <473273@nixpkgs.nixlore.dev> <473273.rc2645731171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473273#discussion_r2646814874
X-GitHub-Login: r-vdp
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

Yeah, this is static data about a nixos config, so I think it could arguably belong there. Not sure what's the procedure to include additional data in bootspec though, can we simply add new fields to the `org.nixos.bootspec.v1` extension, or should we have a separate extension? I would hope that existing tools can handle extra fields that they don't know about.
