From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NetworkManager: 10-second delay for wifi after wake
Date: Wed, 08 Apr 2026 06:36:30 +0000
Message-ID: <476906.c4204301995@nixpkgs.nixlore.dev>
In-Reply-To: <476906@nixpkgs.nixlore.dev>
References: <476906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/476906#issuecomment-4204301995
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> NM kills wpa_supplicant about a second after taking ownership and re-spawns it.

Something is causing wpa_supplicant.service to be restarted, but it doesn't look like the process is being killed, otherwise you wouldn't see "Stopping WPA Supplicant instance...".

> NM kills wpa_supplicant about a second after taking ownership and re-spawns it. 

No, I doubt Networkmanager has anything to do with it. Most likely wpa_supplicant is being started before the network interfaces are set up and is being re-started by this udev rule:
```nix
  # Restart wpa_supplicant when a wlan device appears or disappears. This is
  # only needed when an interface hasn't been specified by the user.
  services.udev.extraRules = optionalString (cfg.interfaces == [ ]) ''
    ACTION=="add|remove", SUBSYSTEM=="net", ENV{DEVTYPE}=="wlan", \
    RUN+="${systemctl} try-restart wpa_supplicant.service"
  '';
```

I guess that in this case NetworkManager will configure the interface, so the rule is not needed. It should probably be gated behind `cfg.autoDetectInterfaces`.

Anyway, this shouldn't causes much trouble, at worse the network will take a little longer to become online at boot.
