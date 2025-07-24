From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] nixos/systemd: convert extraConfig to rfc 42
Date: Thu, 24 Jul 2025 16:43:41 +0000
Message-ID: <426692.rc2229024964@nixpkgs.nixlore.dev>
In-Reply-To: <426692.patch.5bc2d42ba9c8@nixpkgs.nixlore.dev>
References: <426692@nixpkgs.nixlore.dev> <426692.patch.5bc2d42ba9c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426692#discussion_r2229024964
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
> @@ -160,12 +168,16 @@ in
> [...]
> +    settings.Manager = mkOption {
> +      default = { };
> +      type = lib.types.submodule {
> +        freeformType = types.attrsOf unitOption;
> +      };
> +      example = {
> +        DefaultLimitCORE = "infinity";
> +      };

Same as above wrt. default and example.
