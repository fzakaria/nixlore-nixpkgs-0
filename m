From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: init
Date: Tue, 28 Jul 2026 17:07:24 +0000
Message-ID: <540530.rc3667660983@nixpkgs.nixlore.dev>
In-Reply-To: <540530.rc3641101730@nixpkgs.nixlore.dev>
References: <540530@nixpkgs.nixlore.dev> <540530.rc3641101730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540530#discussion_r3667660983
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

What should it launch? Did you mean support for `config.services.displayManager.autoLogin` as done in `nixos/dms-greeter`?
