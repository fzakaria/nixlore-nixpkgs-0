From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] font-bitstream-{100dpi,75dpi,type1}: refactor, move to pkgs/by-name and rename from xorg.fontbitstream*, xorg.fontbitstreamspeedo: drop
Date: Sun, 14 Sep 2025 11:02:42 +0000
Message-ID: <442323.rc2347258619@nixpkgs.nixlore.dev>
In-Reply-To: <442323.patch.e9742cf527bd@nixpkgs.nixlore.dev>
References: <442323@nixpkgs.nixlore.dev> <442323.patch.e9742cf527bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442323#discussion_r2347258619
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
> @@ -1000,3 +973,8 @@ self: super:
>    mapNamesToAttrs (setLicense lib.licenses.unfreeRedistributable) redist
>    // mapNamesToAttrs (setLicense lib.licenses.unfree) unfree
>  )
> +
> +# deprecate some packages
> +// lib.optionalAttrs config.allowAliases {
> +  fontbitstreamspeedo = throw "Bitstream Speedo is an obsolete font format that hasn't been supported by Xorg since 2005";

That's convention in `aliases.nix` to allow scripts to pick this up for removal eventually:

```suggestion
  fontbitstreamspeedo = throw "Bitstream Speedo is an obsolete font format that hasn't been supported by Xorg since 2005"; # Added 2025-09-14
```
