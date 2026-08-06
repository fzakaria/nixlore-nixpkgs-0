From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: init
Date: Thu, 06 Aug 2026 09:54:19 +0000
Message-ID: <540530.rc3727719993@nixpkgs.nixlore.dev>
In-Reply-To: <540530.rc3641101730@nixpkgs.nixlore.dev>
References: <540530@nixpkgs.nixlore.dev> <540530.rc3641101730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540530#discussion_r3727719993
X-GitHub-Login: JohnRTitor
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

https://github.com/NixOS/nixpkgs/blob/04607e1165ac22c5fde6dcc54c9e0b3c0487c555/nixos/modules/services/display-managers/cosmic-greeter.nix#L41

I was looking for something like this, but not sure if noctalia-greeter supports this.
