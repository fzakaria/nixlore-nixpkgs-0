From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wireless: add enableHardening option
Date: Sat, 07 Feb 2026 13:34:51 +0000
Message-ID: <484382.c3864517869@nixpkgs.nixlore.dev>
In-Reply-To: <484382@nixpkgs.nixlore.dev>
References: <484382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484382#issuecomment-3864517869
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this mean that some things will run as root when activated via dbus?

No, the service runs with the correct user even when activated by dbus, because in this case dbus simply starts our systemd service. It would be a problem if it were to run the command specified in the dbus service file, but it's not the case.

> Maybe we should override the setting if enableHardening is on which should be possible using systemd.services.….

Note that the file in question is a *dbus* service: it looks like a systemd unit file, but it's a different thing and can't be modified from NixOS. But in this case it doesn't matter.
