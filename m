From: "Svenum" <Svenum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solaar: init
Date: Thu, 06 Aug 2026 21:37:54 +0000
Message-ID: <497516.rc3732017484@nixpkgs.nixlore.dev>
In-Reply-To: <497516.rc3716478715@nixpkgs.nixlore.dev>
References: <497516@nixpkgs.nixlore.dev> <497516.rc3716478715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497516#discussion_r3732017484
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/solaar.nix b/nixos/modules/programs/solaar.nix
> @@ -0,0 +1,84 @@
> [...]
> +    systemd.user.services.solaar = mkIf cfg.userService.enable {
> +      description = "Solaar, the open source driver for Logitech devices";
> +      wantedBy = [ "graphical-session.target" ];
> +      partOf = [ "graphical-session.target" ];
> +      after = [ "dbus.service" ];
> +      serviceConfig = {
> +        Type = "simple";
> +        ExecStart = "${lib.getExe cfg.package} --window ${cfg.userService.window} --battery-icons ${cfg.userService.batteryIcons} ${lib.strings.join " " cfg.userService.extraArgs}";

Done. I didn't know that this function exists :+1:
