From: "MishowHD" <MishowHD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanager/iwd: Wi-Fi with iwd backend not working after boot, requires manual restart of iwd+NetworkManager
Date: Tue, 11 Aug 2026 23:03:57 +0000
Message-ID: <551427.c5259866539@nixpkgs.nixlore.dev>
In-Reply-To: <551427@nixpkgs.nixlore.dev>
References: <551427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/551427#issuecomment-5259866539
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found the root cause and a working fix.

The race: `iwd.service` starts and does its wiphy scan before the
kernel/udev has finished setting up the wireless interface. Since
NetworkManager forces iwd's `DriverQuirks.DefaultInterface` quirk
(single-interface mode), iwd logs `No default interface for wiphy N`
and never retries, even once the interface shows up moments later
(visible in the journal: `udev interface=wlan0` arrives *after* the
"No default interface" error).

This matches a known issue documented on the ArchWiki:
https://wiki.archlinux.org/title/Iwd#Restarting_iwd.service_after_boot

Workaround

    systemd.services.iwd = {
      after = [ "sys-subsystem-net-devices-wlan0.device" ];
      wants = [ "sys-subsystem-net-devices-wlan0.device" ];
    };

Tested on lap-01 across several reboots, no more "No default interface"
errors and Wi-Fi comes up immediately without manually restarting iwd.

Happy to open a PR scoping this into
`nixos/modules/services/networking/iwd.nix` (gated to the NM+iwd branch
that already sets `DriverQuirks.DefaultInterface`) if a maintainer
thinks it's the right direction — wanted to confirm it's a sane
approach first.
