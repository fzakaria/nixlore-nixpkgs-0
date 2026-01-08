From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] nixos/test-driver: add support for nspawn containers
Date: Thu, 08 Jan 2026 15:51:59 +0000
Message-ID: <478109.rc2672906242@nixpkgs.nixlore.dev>
In-Reply-To: <478109.patch.628195bf0158@nixpkgs.nixlore.dev>
References: <478109@nixpkgs.nixlore.dev> <478109.patch.628195bf0158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478109#discussion_r2672906242
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/guest-networking-options.nix b/nixos/modules/virtualisation/guest-networking-options.nix
> @@ -0,0 +1,138 @@
> [...]
> +      internal = true;
> +      description = "Primary IPv6 address used in /etc/hosts.";
> +    };
> +
> +    virtualisation.vlans = lib.mkOption {
> +      type = types.listOf types.ints.unsigned;
> +      default = if cfg.interfaces == { } then [ 1 ] else [ ];
> +      defaultText = lib.literalExpression ''if cfg.interfaces == {} then [ 1 ] else [ ]'';

The defaultText in the mkOption references "cfg.interfaces" but the actual default expression checks "config.virtualisation.interfaces". While both resolve to the same value, the defaultText should match the implementation for consistency and clarity.
```suggestion
      defaultText = lib.literalExpression ''if config.virtualisation.interfaces == {} then [ 1 ] else [ ]'';
```
