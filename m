From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] polymath: init at 1.4.0.7
Date: Mon, 01 Jun 2026 18:04:59 +0000
Message-ID: <495100.c4595210121@nixpkgs.nixlore.dev>
In-Reply-To: <495100@nixpkgs.nixlore.dev>
References: <495100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495100#issuecomment-4595210121
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some more info about connecting to the device & flashing the firmware on the device using polymath. For starters, there should presumably be a new `hardware.flux-keyboard.enable` option which enables the udev and polkit options.

```nix
  # etc/udev/rules.d/99-flux-keyboard.rules
  services.udev.packages = [ polymath ];
  ```
  
Polymath includes udev rules which are needed.

For the firmware flashing stage, it wants to mount a fs during it. Polymath includes  `etc/polkit-1/rules.d/10-rpi-rp2-mount.rules` for that, but for some reason it didnt seem to work for me, i had to resort to manually clicking on the flashing device in nautilus myself so it wouldn't get stuck :(

Also slightly unrelated info for anyone using usbguard, i needed to allow these devices in my rules, for connection & flashing:
```nix
  services.usbguard.rules = ''
    allow id 3761:*    # Flux Keyboard (all modes/products)
    allow id 2207:350a # Rockchip loader (SoC firmware flashing)
    allow id 2e8a:0003 # RP2 Boot — RP2040 BOOTSEL bootloader (key-matrix MCU flashing)
    allow id 0424:2514 # Flux internal USB hub (re-enumerates on flash)
  '';
```
