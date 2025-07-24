From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: fix shell session outputs being piped to syslog
Date: Thu, 24 Jul 2025 11:49:32 +0000
Message-ID: <427541.rc2228289123@nixpkgs.nixlore.dev>
In-Reply-To: <427541.patch.b3f5cd0ba8e7@nixpkgs.nixlore.dev>
References: <427541@nixpkgs.nixlore.dev> <427541.patch.b3f5cd0ba8e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427541#discussion_r2228289123
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -33,6 +33,42 @@ let
> [...]
> +       # see config.services.xserver.displayManager.importedVariables
> +       ${
> +         "/run/current-system/systemd/bin/systemctl --user import-environment "
> +         + toString [
> +           "DBUS_SESSION_BUS_ADDRESS"
> +           "XDG_SESSION_ID"
> +         ]
> +       }

Looks a bit cleaner to me:

```suggestion
      /run/current-system/systemd/bin/systemctl --user import-environment ${
        toString [
          "DBUS_SESSION_BUS_ADDRESS"
          "XDG_SESSION_ID"
        ]
      }
```
