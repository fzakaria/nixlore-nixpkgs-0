From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos/network-interfaces: remove network-setup"
Date: Mon, 13 Apr 2026 06:01:13 +0000
Message-ID: <509378.c4234180433@nixpkgs.nixlore.dev>
In-Reply-To: <509378@nixpkgs.nixlore.dev>
References: <509378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509378#issuecomment-4234180433
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  When we transition to stage 2, systemd maintains its information about unit state between stages and remembers that the device units were already active.

This is likely to cause more problems: there isn't just network-interfaces.nix using .device unit to start services in stage-2. wpa_supplicant and hostapd could probably be affected too. From a quick grep I also see `infnoise`, `freefall`, `consul`, `virtualbox-host` are doing this.
