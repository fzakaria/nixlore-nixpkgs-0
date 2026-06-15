From: "lunagl" <lunagl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Mon, 15 Jun 2026 09:56:43 +0000
Message-ID: <531887.rc3412563934@nixpkgs.nixlore.dev>
In-Reply-To: <531887.r4496302154@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.r4496302154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3412563934
X-GitHub-Login: lunagl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart-015x/package.nix b/pkgs/by-name/st/stalwart-015x/package.nix
> @@ -0,0 +1,220 @@
> [...]
> +  callPackage,
> +  withFoundationdb ? false,
> +  stalwartEnterprise ? false,
> +  buildPackages,
> +}:
> +
> +rustPlatform.buildRustPackage (finalAttrs: {
> +  pname = "stalwart" + (lib.optionalString stalwartEnterprise "-enterprise") + "-015x";

The version is part of `name` anyway, no need to add the extra suffix here
