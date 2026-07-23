From: "neobrain" <neobrain@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moonshine: init
Date: Thu, 23 Jul 2026 08:47:05 +0000
Message-ID: <544393.rc3636738994@nixpkgs.nixlore.dev>
In-Reply-To: <544393.patch.26523b4c828f@nixpkgs.nixlore.dev>
References: <544393@nixpkgs.nixlore.dev> <544393.patch.26523b4c828f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544393#discussion_r3636738994
X-GitHub-Login: neobrain
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/moonshine.nix b/nixos/modules/services/networking/moonshine.nix
> @@ -0,0 +1,180 @@
> [...]
> +
> +    users.users.${cfg.user}.linger = true;
> +
> +    systemd.services.moonshine = {
> +      description = "Moonshine game streaming server";
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "network.target" ];
> +      path = cfg.extraPackages;

What applications have you tested against the module? Are all of X11 / wayland / gamescope covered? It seems there's a hard dependency on having xwayland in PATH here without which nothing will launch.

Perhaps you only tested with `extraPackages` that accidentally took care of that during testing? Given that nothing works without, it should be added directly here.
