From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/proton-vpn: Add module for splitting and Proton protocols
Date: Tue, 24 Nov 2026 11:30:28 +0000
Message-ID: <589141.rc4679340851@nixpkgs.nixlore.dev>
In-Reply-To: <589141.patch.8ddf6a95fdfe@nixpkgs.nixlore.dev>
References: <589141@nixpkgs.nixlore.dev> <589141.patch.8ddf6a95fdfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589141#discussion_r4679340851
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/proton-vpn.nix b/nixos/modules/programs/proton-vpn.nix
> @@ -0,0 +1,106 @@
> [...]
> +    }
> +    (lib.mkIf (cfg.gui.enable || cfg.cli.enable) (
> +      lib.mkMerge [
> +        {
> +          environment.systemPackages =
> +            lib.optional cfg.gui.enable cfg.gui.package ++ lib.optional cfg.cli.enable cfg.cli.package;
> +
> +          networking.networkmanager.enable = true;

```suggestion
          networking.networkmanager.enable = lib.mkDefault true;
```
