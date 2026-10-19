From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/atlantis: init
Date: Mon, 19 Oct 2026 16:42:48 +0000
Message-ID: <438725.rc4316384719@nixpkgs.nixlore.dev>
In-Reply-To: <438725.rc4316312482@nixpkgs.nixlore.dev>
References: <438725@nixpkgs.nixlore.dev> <438725.rc4316312482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438725#discussion_r4316384719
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

Might also be unfortunate if a service restarted when a secret was updated and interrupts a tofu plan/apply.
