From: "lukts30" <lukts30@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libguestfs-appliance-nixos: init
Date: Thu, 04 Dec 2025 23:52:15 +0000
Message-ID: <467947.rc2590966584@nixpkgs.nixlore.dev>
In-Reply-To: <467947.patch.858dfc327299@nixpkgs.nixlore.dev>
References: <467947@nixpkgs.nixlore.dev> <467947.patch.858dfc327299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467947#discussion_r2590966584
X-GitHub-Login: lukts30
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libguestfs-appliance-nixos/package.nix b/pkgs/by-name/li/libguestfs-appliance-nixos/package.nix
> @@ -0,0 +1,246 @@
> [...]
> +  supermin2 = supermin.overrideAttrs (previousAttrs: {
> +    patches = [
> +      # Fixes /lib/modules/
> +      (fetchpatch {
> +        url = "https://github.com/libguestfs/supermin/commit/8effa5a686037ba3c2f8c97753f398b73cc54881.patch";
> +        hash = "sha256-urOdAUtjybXrp/6Me/5oHjFTGOxSESplh9E4oJ0c5l4=";
> +      })
> +    ];

The `fetchpatch` can be removed when https://github.com/NixOS/nixpkgs/pull/466914 gets merged
