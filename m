From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: fix shell session outputs being piped to syslog
Date: Sat, 13 Dec 2025 20:39:08 +0000
Message-ID: <427541.rc2616517664@nixpkgs.nixlore.dev>
In-Reply-To: <427541.patch.b3f5cd0ba8e7@nixpkgs.nixlore.dev>
References: <427541@nixpkgs.nixlore.dev> <427541.patch.b3f5cd0ba8e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427541#discussion_r2616517664
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -33,6 +33,41 @@ let
> [...]
> +      # Import environment variables into the systemd user environment.
> +      # see config.services.xserver.displayManager.importedVariables
> +      /run/current-system/systemd/bin/systemctl --user import-environment ${
> +        toString [
> +          "DBUS_SESSION_BUS_ADDRESS"
> +          "XDG_SESSION_ID"
> +        ]
> +      }

```suggestion
      /run/current-system/systemd/bin/systemctl --user import-environment ${
        lib.concatStringsSep " " [
          "DBUS_SESSION_BUS_ADDRESS"
          "XDG_SESSION_ID"
        ]
      }
```
using toString on a list is kinda dirty, lets be explicit here
