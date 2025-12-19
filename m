From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/hardware.opentabletdriver: Stuck on "Connecting to OpenTabletDriver Daemon" after upgrade to 25.11
Date: Fri, 19 Dec 2025 21:04:37 +0000
Message-ID: <469340.c3676615501@nixpkgs.nixlore.dev>
In-Reply-To: <469340@nixpkgs.nixlore.dev>
References: <469340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/469340#issuecomment-3676615501
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Workaround

Add this to your NixOS configuration:
```nix
{ pkgs, ... }:

{
  # rest of your config

  hardware.opentabletdriver.enable = true;

  systemd.user.services.opentabletdriver.serviceConfig.ExecStartPre = (
    pkgs.writeShellScript "disable-for-gdm-greeter" ''
      if [[ "$USER" = "gdm-greeter" ]]; then
        exit 1
      fi
    ''
  );
}
```

Rebuild your system and switch to configuration.
Then either restart your system or run `sudo pkill -KILL OpenTabletDrive` (not Drive**r**!).
You may need to manually clean up a temporary file with `sudo rm /tmp/CoreFxPipe_OpenTabletDriver.Daemon` and restart OTD with `systemctl restart --user opentabletdriver`.
