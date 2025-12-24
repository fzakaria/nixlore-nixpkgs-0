From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-init: read required data from boot.json
Date: Wed, 24 Dec 2025 13:52:18 +0000
Message-ID: <473273.rc2645733613@nixpkgs.nixlore.dev>
In-Reply-To: <473273.patch.b5bb5d22da42@nixpkgs.nixlore.dev>
References: <473273@nixpkgs.nixlore.dev> <473273.patch.b5bb5d22da42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473273#discussion_r2645733613
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/activation/top-level.nix b/nixos/modules/system/activation/top-level.nix
> @@ -33,18 +33,35 @@ let
> [...]
> +    # Copy the file to avoid needing to do another fork in initrd to canonicalise the path
> +    cp "${
> +      pkgs.writers.writeJSON "nixos-metadata.json" (
> +        {
> +          firmware = "${config.hardware.firmware}/lib/firmware";
> +          modprobe_binary = "${pkgs.kmod}/bin/modprobe";
> +          nix_store_mount_opts = config.boot.nixStoreMountOpts;
> +          extra_dependencies = config.system.extraDependencies;

What is this doing here?

```suggestion
```
