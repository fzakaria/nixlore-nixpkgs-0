From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kdePackages: Plasma 6.5.5 -> 6.6
Date: Wed, 14 Jan 2026 07:58:13 +0000
Message-ID: <479797.rc2689369386@nixpkgs.nixlore.dev>
In-Reply-To: <479797.patch.88327eb3879b@nixpkgs.nixlore.dev>
References: <479797@nixpkgs.nixlore.dev> <479797.patch.88327eb3879b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479797#discussion_r2689369386
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/plasma-login-manager.nix b/nixos/modules/services/display-managers/plasma-login-manager.nix
> @@ -0,0 +1,125 @@
> [...]
> +    systemd.services.plasmalogin = {
> +      path = [ cfg.package ];
> +      wantedBy = [ "graphical.target" ];
> +      restartIfChanged = false;
> +    };
> +
> +    # don't install generic nixos display manager unit
> +    systemd.services.display-manager.enable = false;

so that we don't forget: we need to incorporate the feedback that was given on matrix here.
