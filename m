From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/proton-vpn: Add module for splitting and Proton protocols
Date: Sun, 06 Dec 2026 13:49:07 +0000
Message-ID: <589141.rc4817048523@nixpkgs.nixlore.dev>
In-Reply-To: <589141.patch.8ddf6a95fdfe@nixpkgs.nixlore.dev>
References: <589141@nixpkgs.nixlore.dev> <589141.patch.8ddf6a95fdfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589141#discussion_r4817048523
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/proton-vpn.nix b/nixos/modules/programs/proton-vpn.nix
> @@ -0,0 +1,106 @@
> [...]
> +    splitTunneling.enable = lib.mkOption {
> +      type = lib.types.bool;
> +      default = cfg.gui.enable;
> +      defaultText = lib.literalExpression "config.programs.proton-vpn.gui.enable";
> +      description = ''
> +        Whether to enable the privileged split tunneling daemon, which uses BCC
> +        and matching kernel headers to load eBPF programs. Split tunneling is
> +        currently supported by the GUI and requires it to be enabled.

I would use the same wording as in `protonProtocols.enable`
