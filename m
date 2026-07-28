From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noctalia-greeter: init
Date: Tue, 28 Jul 2026 21:43:27 +0000
Message-ID: <540530.rc3669391882@nixpkgs.nixlore.dev>
In-Reply-To: <540530.patch.01cc62cd183a@nixpkgs.nixlore.dev>
References: <540530@nixpkgs.nixlore.dev> <540530.patch.01cc62cd183a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540530#discussion_r3669391882
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/noctalia-greeter.nix b/nixos/modules/services/display-managers/noctalia-greeter.nix
> @@ -0,0 +1,123 @@
> [...]
> +        };
> +      };
> +
> +      services.greetd = {
> +        enable = mkDefault true;
> +        settings.default_session.command = mkDefault "${getExe' cfg.package "noctalia-greeter-session"} ${lib.escapeShellArgs cfg.extraArgs}";
> +      };
> +

missed this on first pass but the sync feature requires polkit so we should add `security.polkit.enable = mkDefault true;` somewhere around here
