From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] davinci-resolve(-studio): install/fix auxillary applications and udev rules
Date: Wed, 08 Apr 2026 19:26:41 +0000
Message-ID: <508039.c4209027413@nixpkgs.nixlore.dev>
In-Reply-To: <508039@nixpkgs.nixlore.dev>
References: <508039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508039#issuecomment-4209027413
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding potentially missing udev rules, as a temporary solution, users should probably add:

```
  services.udev.extraRules = ''
    # Blackmagic Design DaVinci Editor Keyboard / Speed Editor
    SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTRS{idVendor}=="1edb", ATTRS{idProduct}=="da10", MODE="0666", TAG+="uaccess"
    KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="1edb", ATTRS{idProduct}=="da10", MODE="0666", TAG+="uaccess"
  '';
}
```

Then I'll report this upstream to Blackmagic Design
