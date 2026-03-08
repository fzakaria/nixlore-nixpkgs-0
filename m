From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solaar: init
Date: Sun, 08 Mar 2026 14:45:21 +0000
Message-ID: <497516.rc2901927744@nixpkgs.nixlore.dev>
In-Reply-To: <497516.patch.41e401ae9fd8@nixpkgs.nixlore.dev>
References: <497516@nixpkgs.nixlore.dev> <497516.patch.41e401ae9fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497516#discussion_r2901927744
X-GitHub-Login: keenanweaver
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
> +        ExecStart = "${cfg.package}/bin/solaar --window ${cfg.window} --battery-icons ${cfg.batteryIcons} ${cfg.extraArgs}";

```suggestion
        ExecStart = "${lib.getExe cfg.package} --window ${cfg.window} --battery-icons ${cfg.batteryIcons} ${cfg.extraArgs}";
```

In case someone uses a package with a different binary name.
