From: "Stebalien" <Stebalien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/videoDrivers: displaylink regression due to knownVideoDriverPackages
Date: Thu, 19 Feb 2026 05:34:58 +0000
Message-ID: <491861.c3924789441@nixpkgs.nixlore.dev>
In-Reply-To: <491861@nixpkgs.nixlore.dev>
References: <491861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/491861#issuecomment-3924789441
X-GitHub-Login: Stebalien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`services.xserver.drivers` is a pretty low-level option and is more than just a list of driver names. I don't think exposing it would help here.

In terms of fixing it, I've proposed: https://github.com/NixOS/nixpkgs/pull/491981.

However, this is not my preferred fix. I _think_ it should be possible to use a "Device" section instead of the "OutputClass" section currently included in `displaylink.nix`:

https://github.com/NixOS/nixpkgs/blob/ce1b5c56a71be78eea722eecdbaa2f5e8809da8e/nixos/modules/hardware/video/displaylink.nix#L36-L44

If it is, we'd be able to actually use the drivers array as intended:

```
    services.xserver.drivers = [
      {
        name = "displaylink";
        enableTearFree = true;
        # The X driver is not displaylink.
        driverName = "modesetting"; 
        display = true;
        deviceSection = ''
          Option "AccelMethod" "none"
        '';
      }
    ];
```

However, at a minimum, we'd need some way to "match" the displaylink device, I think? I see some discussion in a random github issue (https://github.com/DisplayLink/evdi/issues/133) that makes me think that configuring this with "OutputClass" may not be the only way.

Unfortunately, given that I lack such a device to play with (and that Xorg documentation makes my head hurt) I can't really make any progress here.

I'm hoping @peterhoeg might be able to shed some light on how to proceed here.
