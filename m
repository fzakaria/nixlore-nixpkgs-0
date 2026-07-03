From: "bokicoder" <bokicoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "nixos/pipewire: minor refactor"
Date: Fri, 03 Jul 2026 15:17:09 +0000
Message-ID: <537898.rc3520729165@nixpkgs.nixlore.dev>
In-Reply-To: <537898.rc3520657762@nixpkgs.nixlore.dev>
References: <537898@nixpkgs.nixlore.dev> <537898.rc3520657762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537898#discussion_r3520729165
X-GitHub-Login: bokicoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -58,11 +53,27 @@ let
> [...]
> +        location: config:
> +        mapAttrs' (
> +          name: value:
> +          nameValuePair "share/pipewire/${location}.conf.d/${name}.conf" (json.generate name value)
> +        ) config
> +      )
> +      # cfg.extraConfig contains deprecated options, i.e. client-rt
> +      (

Indeed, I've revised it. How does it look now?
