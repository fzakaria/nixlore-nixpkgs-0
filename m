From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxml2: fix attribute normalization regression
Date: Tue, 07 Oct 2025 12:49:59 +0000
Message-ID: <449464.rc2410522863@nixpkgs.nixlore.dev>
In-Reply-To: <449464.patch.dedd3c3f5344@nixpkgs.nixlore.dev>
References: <449464@nixpkgs.nixlore.dev> <449464.patch.dedd3c3f5344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449464#discussion_r2410522863
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
> @@ -58,6 +58,15 @@ let
> [...]
>          hash = "sha256-jumHSiIMDzqG2hvPUdcBP8LsszcU+loOY+vqEh/0Yqo=";
>        };
> +      extraPatches = [
> +        # Fixes a regression in attribute normalization.
> +        # Also see https://www.postgresql.org/message-id/flat/0756AC61-FBA3-46E2-B3C2-19B58B65EBDC%2540yesql.se
> +        # To be removed with 2.15.1.
> +        (fetchpatch2 {
> +          url = "https://gitlab.gnome.org/GNOME/libxml2/-/commit/da45a190f718e8e2f0e3d2a6325ffa23abc8b90c.patch";

Nit: I think it's risky to use `fetchpatch2` without some `?full_index` thing?  More reliable to have `fetchpatch` otherwise IIRC.
