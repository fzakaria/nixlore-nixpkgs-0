From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] nixos/systemd: convert extraConfig to rfc 42
Date: Thu, 24 Jul 2025 16:42:53 +0000
Message-ID: <426692.rc2229023256@nixpkgs.nixlore.dev>
In-Reply-To: <426692.patch.fad6dbb9e676@nixpkgs.nixlore.dev>
References: <426692@nixpkgs.nixlore.dev> <426692.patch.fad6dbb9e676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426692#discussion_r2229023256
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd.nix b/nixos/modules/system/boot/systemd.nix
> @@ -406,20 +407,16 @@ in
> [...]
> +    settings.Manager = mkOption {
> +      default = { };
> +      type = lib.types.submodule {
> +        freeformType = types.attrsOf unitOption;
> +      };
> +      example = {
> +        DefaultLimitCORE = "infinity";
> +      };

Let’s not have a useless example. I’m fine just dropping it if we can’t think of something else to put in there. (`CtrlAltDelBurstAction = "none";`? The watchdog stuff?)
