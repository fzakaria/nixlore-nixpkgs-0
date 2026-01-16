From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers: move "generic" DM unit to its own option set
Date: Fri, 16 Jan 2026 10:24:40 +0000
Message-ID: <480050.rc2697909050@nixpkgs.nixlore.dev>
In-Reply-To: <480050.patch.e49259f4897c@nixpkgs.nixlore.dev>
References: <480050@nixpkgs.nixlore.dev> <480050.patch.e49259f4897c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480050#discussion_r2697909050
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

```suggestion
    systemd.targets.getty.wants = lib.mkIf (!config.services.displayManager.enable) [
```
that options is always defined
