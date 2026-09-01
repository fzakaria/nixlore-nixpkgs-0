From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caelestia-shell: init module
Date: Tue, 01 Sep 2026 02:29:09 +0000
Message-ID: <555829.rc3900233179@nixpkgs.nixlore.dev>
In-Reply-To: <555829.rc3876840110@nixpkgs.nixlore.dev>
References: <555829@nixpkgs.nixlore.dev> <555829.rc3876840110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555829#discussion_r3900233179
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/wayland/caelestia-shell.nix b/nixos/modules/programs/wayland/caelestia-shell.nix
> @@ -0,0 +1,227 @@
> [...]
> +          material-symbols
> +          rubik
> +          nerd-fonts.caskaydia-cove
> +          nerd-fonts.jetbrains-mono
> +        ];
> +      })
> +
> +      (lib.mkIf cfg.recommendedServices.enable {

This is quite a lot of machinery to enable just by enabling this service. It's one thing to say that it requires polkit and rtkit to run properly, but things such as hyprland and networkmanager should probably keep being gated behind some sort of `recommendedServices` toggle.

Do you (PR author) have some sort of overview of which of these services are optional, and which are absolutely required for the service to run?
