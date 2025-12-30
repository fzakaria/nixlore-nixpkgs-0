From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-init: read required data from boot.json
Date: Tue, 30 Dec 2025 20:58:13 +0000
Message-ID: <473273.rc2653891354@nixpkgs.nixlore.dev>
In-Reply-To: <473273.rc2645731171@nixpkgs.nixlore.dev>
References: <473273@nixpkgs.nixlore.dev> <473273.rc2645731171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473273#discussion_r2653891354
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

So, there is an [RFC for a nixos bootspec v2 spec](https://github.com/NixOS/rfcs/pull/165). It looks stalled however and I wouldn't want to be blocked by trying to move that forward.

I see three pragmatic options:
1. Add the new keys to the current `org.nixos.bootspec.v1`, which means adding keys that are not described in the v1 spec (and the spec does not explicitly state whether this is allowed)
2. Add the new keys to a new bootspec extension, something like `org.nixos-init.v1`, which has no formally defined spec and is only supposed to be consumed by nixos-init
3. Keep this data outside of bootspec as it currently is in this PR

Do you have thoughts on this?
