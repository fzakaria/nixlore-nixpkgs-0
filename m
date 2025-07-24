From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ly: fix shell session outputs being piped to syslog
Date: Thu, 24 Jul 2025 11:33:05 +0000
Message-ID: <427541.rc2228255018@nixpkgs.nixlore.dev>
In-Reply-To: <427541.patch.b3f5cd0ba8e7@nixpkgs.nixlore.dev>
References: <427541@nixpkgs.nixlore.dev> <427541.patch.b3f5cd0ba8e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427541#discussion_r2228255018
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/ly.nix b/nixos/modules/services/display-managers/ly.nix
> @@ -33,6 +33,42 @@ let
> [...]
> +       else
> +           # TODO: Do we need this? Should not the session always exist?
> +           echo "error: unknown session $1" 1>&2
> +           exit 1
> +       fi
> +     else
> +       # not a TTY session, but X11 or Wayland
> +       source ${dmcfg.sessionData.wrapper};

The indentation looks a bit off:

```suggestion
    #! ${pkgs.bash}/bin/bash
    if [ "$XDG_SESSION_TYPE" = "tty" ]; then

      . /etc/profile
      if test -f ~/.profile; then
          source ~/.profile
      fi

      cd "$HOME"

      # Import environment variables into the systemd user environment.
      # see config.services.xserver.displayManager.importedVariables
      ${
        "/run/current-system/systemd/bin/systemctl --user import-environment "
        + toString [
          "DBUS_SESSION_BUS_ADDRESS"
          "XDG_SESSION_ID"
        ]
      }

      if test "$1"; then
          # Run the supplied session command. Remove any double quotes with eval.
          eval exec "$@"
      else
          # TODO: Do we need this? Should not the session always exist?
          echo "error: unknown session $1" 1>&2
          exit 1
      fi
    else
      # not a TTY session, but X11 or Wayland
      source ${dmcfg.sessionData.wrapper};
```
