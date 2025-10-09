From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m1n1: remove need for `overrideAttrs` for branding
Date: Thu, 09 Oct 2025 00:09:27 +0000
Message-ID: <450119.rc2415272452@nixpkgs.nixlore.dev>
In-Reply-To: <450119.rc2415253340@nixpkgs.nixlore.dev>
References: <450119@nixpkgs.nixlore.dev> <450119.rc2415253340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450119#discussion_r2415272452
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/m1/m1n1/package.nix b/pkgs/by-name/m1/m1n1/package.nix
> @@ -20,9 +20,9 @@ stdenv.mkDerivation (finalAttrs: {
>      hash = "sha256-J1PZVaEdI6gx/qzsoVW1ehRQ/ZDKzdC1NgIGgBqxQ+0=";
>    };
>  
> -  postPatch = lib.optionalString withBranding ''
> -    ln -s ${nixos-icons}/share/icons/hicolor/128x128/apps/nix-snowflake.png data/custom_128.png
> -    ln -s ${nixos-icons}/share/icons/hicolor/256x256/apps/nix-snowflake.png data/custom_256.png
> +  postPatch = lib.optionalString (lib.isString customLogo) ''

Great, applied your change and modified the `meta.longDescription` to match.
