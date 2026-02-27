From: "manuel-plavsic" <manuel-plavsic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: Fibocom 350-GL modem issues
Date: Fri, 27 Feb 2026 08:28:09 +0000
Message-ID: <493446.c3971521571@nixpkgs.nixlore.dev>
In-Reply-To: <493446@nixpkgs.nixlore.dev>
References: <493446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493446#issuecomment-3971521571
X-GitHub-Login: manuel-plavsic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That does not happen on my machine. I put it asleep at 19:24, and I woke it up at 8:57. There are no in-between logs.

```
Feb 26 19:24:37 the-world kernel: PM: suspend entry (s2idle)
Feb 26 19:24:37 the-world kernel: Filesystems sync: 0.013 seconds
Feb 27 08:57:37 the-world kernel: Freezing user space processes
Feb 27 08:57:37 the-world kernel: Freezing user space processes completed (elapsed 0.001 seconds)
Feb 27 08:57:37 the-world kernel: OOM killer disabled.
```

Can you try two different approaches:
- 1. If possible, disable fingerprint reader in BIOS. At least we will know if that is what is causing the suspend interruptions. If that is not the problem, enable it again.
- 2. Add the following to your config.:
  ```nix
  services.udev.extraRules = ''
    # Disable the modem by its physical PCI path (02:00.0)
    ACTION=="add", SUBSYSTEM=="pci", KERNELS=="0000:02:00.0", ATTR{power/wakeup}="disabled"

    # Disable the modem by its hardware IDs (MediaTek)
    ACTION=="add", SUBSYSTEM=="pci", ATTR{vendor}=="0x14c3", ATTR{device}=="0x4d75", ATTR{wakeup}="disabled"

    # Disable wakeup for the Fingerprint Reader
    ACTION=="add", SUBSYSTEM=="usb", ATTR{idVendor}=="06cb", ATTR{idProduct}=="00fc", ATTR{wakeup}="disabled"
  '';
  ```
  - **NOTE**: get the right modem device ID by running `lspci -nn`. MediaTek starts with `14c3`. If there are multiple such entries, then ask the AI what the difference is, and replace the number in `ATTR{device}=="0x4d75"` with your modem device ID (should it be different from mine).

Btw, since `ModemManager` is no longer mentioned in the logs, at appears that the two custom Systemd services are working correctly. So, there is no reason to try the alternative service mentioned earlier here https://github.com/NixOS/nixpkgs/issues/493446#issuecomment-3962164281
