From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rumno: init at 0-unstable-2025-08-13
Date: Wed, 10 Dec 2025 23:40:24 +0000
Message-ID: <433540.rc2608581781@nixpkgs.nixlore.dev>
In-Reply-To: <433540.patch.5338dc64c253@nixpkgs.nixlore.dev>
References: <433540@nixpkgs.nixlore.dev> <433540.patch.5338dc64c253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433540#discussion_r2608581781
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rumno.nix b/nixos/modules/services/misc/rumno.nix
> @@ -0,0 +1,64 @@
> [...]
> +      wantedBy = [ "graphical-session.target" ];
> +      partOf = [ "graphical-session.target" ];
> +      after = [ "graphical-session-pre.target" ];
> +
> +      serviceConfig = {
> +        Type = "dbus";
> +        BusName = "de.rumno.v1";
> +        ExecStart = "${cfg.package}/bin/rumno daemon --foreground ${lib.escapeShellArgs cfg.extraArgs}";

```suggestion
        ExecStart = "${lib.getExe cfg.package} daemon --foreground ${lib.escapeShellArgs cfg.extraArgs}";
```
