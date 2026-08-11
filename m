From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cardwire: init and nixos/cardwired: init
Date: Tue, 11 Aug 2026 23:00:17 +0000
Message-ID: <520557.rc3762341318@nixpkgs.nixlore.dev>
In-Reply-To: <520557.patch.86c0b672fd11@nixpkgs.nixlore.dev>
References: <520557@nixpkgs.nixlore.dev> <520557.patch.86c0b672fd11@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520557#discussion_r3762341318
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/cardwired.nix b/nixos/modules/services/hardware/cardwired.nix
> @@ -0,0 +1,88 @@
> [...]
> +      type = tomlFormat.type;
> +      default = {
> +        auto_apply_gpu_state = true;
> +        experimental_nvidia_block = false;
> +        battery_auto_switch = false;
> +        battery_auto_switch_mode = "hybrid";
> +        external_display_auto_switch = false;
> +      };

Maybe these should be set in `config.services.cardwired.settings` with `lib.mkDefault`? I think they will all be overridden if anyone sets anything in `settings` as it stands.
