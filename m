From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: add wrapper helper
Date: Sun, 31 Aug 2025 02:31:28 +0000
Message-ID: <438728.rc2312191424@nixpkgs.nixlore.dev>
In-Reply-To: <438728.patch.084df7a420e6@nixpkgs.nixlore.dev>
References: <438728@nixpkgs.nixlore.dev> <438728.patch.084df7a420e6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438728#discussion_r2312191424
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -1,60 +1,96 @@
> [...]
> +      wrapProgram "$out/bin/tv" \
> +        --add-flags "--cable-dir $share/share"
> +    '';
> +
> +    passthru = {
> +      updateScript = nix-update-script { };
> +
> +      withPkgs = callPackage ./wrapper.nix { television = finalAttrs.finalPackage; };

`withPackages` would be a more sensible name if we keep this, as I don't think I've seen `withPkgs` anywhere in Nixpkgs before and it functions mostly identically to `python3.withPackages`, etc.
