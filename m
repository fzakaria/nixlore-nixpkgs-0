From: "Swarsel" <Swarsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] homebox: 0.25.0 -> 0.26.2
Date: Wed, 15 Jul 2026 08:24:41 +0000
Message-ID: <532071.rc3585643644@nixpkgs.nixlore.dev>
In-Reply-To: <532071.patch.cdb300c9a34d@nixpkgs.nixlore.dev>
References: <532071@nixpkgs.nixlore.dev> <532071.patch.cdb300c9a34d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532071#discussion_r3585643644
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/homebox.nix b/nixos/tests/homebox.nix
> @@ -21,6 +21,32 @@ in
> [...]
> +            ];
> +            imports = [ self.simple ];
> +            services.homebox = {
> +              secrets = {
> +                HBOX_AUTH_API_KEY_PEPPER = "/run/homebox/pepper";
> +              };
> +            };
> +            system.stateVersion = lib.mkForce "26.11";

we are not doing `stateVersion` gating now right? we can drop this line
