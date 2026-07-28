From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/solaar: init
Date: Tue, 28 Jul 2026 21:19:47 +0000
Message-ID: <497516.rc3669260918@nixpkgs.nixlore.dev>
In-Reply-To: <497516.patch.41e401ae9fd8@nixpkgs.nixlore.dev>
References: <497516@nixpkgs.nixlore.dev> <497516.patch.41e401ae9fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497516#discussion_r3669260918
X-GitHub-Login: Stunkymonkey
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

was this tested at all?

```suggestion
        ExecStart = "${lib.getExe cfg.package} --window ${cfg.userService.window} --battery-icons ${cfg.userService.batteryIcons} ${lib.strings.join " " cfg.userService.extraArgs}";
```

it might be better to use `lib.escapeShellArgs` for the `extraArgs` instead of the `lib.strings.join`, because any argument containing whitespace will be mis-split
