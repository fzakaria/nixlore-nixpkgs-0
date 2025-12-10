From: "crasm" <crasm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing Documentation: nixos/systemd/user requires linger enabled
Date: Wed, 10 Dec 2025 06:04:58 +0000
Message-ID: <469258.c3635534373@nixpkgs.nixlore.dev>
In-Reply-To: <469258@nixpkgs.nixlore.dev>
References: <469258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469258#issuecomment-3635534373
X-GitHub-Login: crasm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another related error message on `nixos-rebuild switch`;
```
$ nixos-rebuild switch
building the system configuration…
reloading user units for core…
Error: Failed to open dbus connection

Caused by:
        Unable to autolaunch a dbus-daemon without a $DISPLAY for X11
restarting sysinit-reactivation.target
Done. The new configuration is /nix/store/<snip>
```
This similarly gets resolved when enabling linger (and the systemd user session). The message is misleading, because enabling the `user@.service` fixes the issue without X11.

@eclairevoyant I see. I am posting this issue here because I think some additional documentation around this would be helpful for minimal/headless NixOS installs. I’m starting to think a new section in the NixOS manual may be the place for this, in addition to some notes in the configuration.nix man page and changing the activation error message.
