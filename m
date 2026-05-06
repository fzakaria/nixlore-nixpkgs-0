From: "BulbaWarrior" <BulbaWarrior@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/blueman: define services in nix
Date: Wed, 06 May 2026 12:53:27 +0000
Message-ID: <517250.rc3195542769@nixpkgs.nixlore.dev>
In-Reply-To: <517250.rc3195300588@nixpkgs.nixlore.dev>
References: <517250@nixpkgs.nixlore.dev> <517250.rc3195300588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517250#discussion_r3195542769
X-GitHub-Login: BulbaWarrior
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/blueman.nix b/nixos/modules/services/desktops/blueman.nix
> @@ -9,15 +9,32 @@ let
> [...]
> +          default = true;
> +          description = "Whether to spawn the Blueman tray applet.";
> +        };
> +
> +        systemdTargets = lib.mkOption {
> +          type = lib.types.listOf lib.types.str;
> +          default = [ "graphical-session.target" ];
> +          example = [ "sway-session.target" ];

this is a user service, so wantedBy a user graphical session
