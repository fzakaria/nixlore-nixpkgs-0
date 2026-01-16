From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] kdePackages: Plasma 6.5.5 -> 6.6
Date: Fri, 16 Jan 2026 00:43:58 +0000
Message-ID: <479797.rc2696460759@nixpkgs.nixlore.dev>
In-Reply-To: <479797@nixpkgs.nixlore.dev>
References: <479797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479797#discussion_r2696460759
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/ttys/getty.nix b/nixos/modules/services/ttys/getty.nix
> @@ -151,11 +151,9 @@ in
> [...]
>      # 'switch-to-configuration switch' will start 'autovt@tty1.service'
>      # and kill the display manager.
> -    systemd.targets.getty.wants =
> -      lib.mkIf (!(config.systemd.services.display-manager.enable or false))
> -        [
> -          "autovt@tty1.service"
> -        ];
> +    systemd.targets.getty.wants = lib.mkIf (!(config.services.displayManager.enable or false)) [

That option is never undefined
