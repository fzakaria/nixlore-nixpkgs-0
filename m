From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/bpfilter: init
Date: Wed, 29 Jul 2026 10:40:57 +0000
Message-ID: <543303.rc3673381366@nixpkgs.nixlore.dev>
In-Reply-To: <543303.patch.02a037e5fe47@nixpkgs.nixlore.dev>
References: <543303@nixpkgs.nixlore.dev> <543303.patch.02a037e5fe47@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543303#discussion_r3673381366
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/bpfilter.nix b/nixos/modules/services/networking/bpfilter.nix
> @@ -0,0 +1,472 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    assertions = [
> +      {
> +        assertion = !config.networking.firewall.enable;

If you are replacing the default firewall anyway, maybe it would be an idea to consume all of the content in `networking.firewall.allow*`? Very optional of course, but it would make it easy to switch without having to configure everything yourself.
