From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solaar: init
Date: Thu, 30 Jul 2026 11:45:14 +0000
Message-ID: <497516.rc3682382823@nixpkgs.nixlore.dev>
In-Reply-To: <497516.rc3669260918@nixpkgs.nixlore.dev>
References: <497516@nixpkgs.nixlore.dev> <497516.rc3669260918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497516#discussion_r3682382823
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/solaar.nix b/nixos/modules/programs/solaar.nix
> @@ -0,0 +1,83 @@
> [...]
> +
> +    systemd.user.services.solaar = mkIf cfg.userService.enable {
> +      description = "Solaar, the open source driver for Logitech devices";
> +      wantedBy = [ "graphical-session.target" ];
> +      after = [ "dbus.service" ];
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${lib.getExe cfg.package} --window ${cfg.window} --battery-icons ${cfg.batteryIcons} ${lib.strings.join " " cfg.extraArgs}";

It was indeed tested. I an a lot of people using this every day in the solaar-flake, but it was never discovered somehow :joy:
