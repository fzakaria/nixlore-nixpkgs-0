From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] netbox_4_6: init at 4.6.8
Date: Sun, 23 Aug 2026 03:22:42 +0000
Message-ID: <530025.rc3837607749@nixpkgs.nixlore.dev>
In-Reply-To: <530025.patch.bf1777e48ecf@nixpkgs.nixlore.dev>
References: <530025@nixpkgs.nixlore.dev> <530025.patch.bf1777e48ecf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530025#discussion_r3837607749
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -434,11 +434,19 @@ in
> [...]
>        default =
> -        if lib.versionAtLeast config.system.stateVersion "26.05" then pkgs.netbox_4_5 else pkgs.netbox_4_4;
> +        if lib.versionAtLeast config.system.stateVersion "26.11" then
> +          pkgs.netbox_4_6
> +        else if lib.versionAtLeast config.system.stateVersion "26.05" then
> +          pkgs.netbox_4_5
> +        else
> +          pkgs.netbox_4_4;

Isn't 4.4 broken anyhow? So lets drop it.
