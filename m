From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Mon, 19 Oct 2026 16:34:48 +0000
Message-ID: <438725.rc4316312482@nixpkgs.nixlore.dev>
In-Reply-To: <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev> <438725.patch.7fb299e9ba6d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#discussion_r4316312482
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/atlantis.nix b/nixos/modules/services/web-apps/atlantis.nix
> @@ -0,0 +1,228 @@
> [...]
> +        script = ''
> +          systemctl restart atlantis.service
> +        '';
> +        serviceConfig = {
> +          Type = "oneshot";
> +        };
> +      };
> +    };

@jwygoda I'm not finding other services that use this pattern. I'm thinking we should leave this out and let users specify `systemd.services.atlantis.restartTriggers` and/or implement this paths systemd system for restarts if their secrets would trigger restarts, what do you think? Is this a common setup and I've just missed it?
