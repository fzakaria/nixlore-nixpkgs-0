From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: init
Date: Fri, 31 Jul 2026 09:17:39 +0000
Message-ID: <540530.rc3689375022@nixpkgs.nixlore.dev>
In-Reply-To: <540530.rc3641101730@nixpkgs.nixlore.dev>
References: <540530@nixpkgs.nixlore.dev> <540530.rc3641101730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540530#discussion_r3689375022
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/noctalia-greeter.nix b/nixos/modules/programs/noctalia-greeter.nix
> @@ -0,0 +1,94 @@
> [...]
> +          inherit user group;
> +          mode = "0644";
> +        };
> +      };
> +
> +      services.greetd = {
> +        enable = mkDefault true;
> +        settings.default_session.command = mkDefault "${getExe' cfg.package "noctalia-greeter-session"} -- ${cfg.greeter-args}";

Not sure, do you want me to copy the entire [`autoLoginCommand = ...`](https://github.com/NixOS/nixpkgs/blob/6e046a96da8cdd8e784a50f553d7f8357f3e3a47/nixos/modules/services/display-managers/dms-greeter.nix#L69) part in `dms-greeter`? Because that seems like a bit of a hack to map desktop files to their `Exec` lines, so it can be run through greetd...
