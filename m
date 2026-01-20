From: "bobrippling" <bobrippling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/linux_rpi4: Broken device trees cause UART failure on Raspberry Pi 4
Date: Tue, 20 Jan 2026 17:09:26 +0000
Message-ID: <465278.c3774010195@nixpkgs.nixlore.dev>
In-Reply-To: <465278@nixpkgs.nixlore.dev>
References: <465278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465278#issuecomment-3774010195
X-GitHub-Login: bobrippling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> [    0.754910] uart-pl011 fe201000.serial: there is not valid maps for state default
> [    0.755161] uart-pl011 fe201000.serial: cts_event_workaround enabled
> [    0.755472] fe201000.serial: ttyAMA1 at MMIO 0xfe201000 (irq = 38, base_baud = 0) is a PL011 rev3
> [    0.755612] serial serial0: tty port ttyAMA1 registered
> [    0.756540] bcm2835-aux-uart fe215040.serial: there is not valid maps for state default
> [    0.756965] bcm2835-aux-uart fe215040.serial: error -EINVAL: unable to register 8250 port
> [    0.756991] bcm2835-aux-uart fe215040.serial: probe with driver bcm2835-aux-uart failed with error -22
> ```

I'm seeing this also - can confirm it started within the last few months

Sadly the workaround (generic linux) doesn't work for me as I boot from SSD and the generic kernel is missing some module config to have it detect the SSD.
