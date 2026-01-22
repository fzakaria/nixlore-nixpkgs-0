From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] usb-modeswitch: fix systemd service
Date: Thu, 22 Jan 2026 04:44:21 +0000
Message-ID: <481179.c3782476498@nixpkgs.nixlore.dev>
In-Reply-To: <481179@nixpkgs.nixlore.dev>
References: <481179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481179#issuecomment-3782476498
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for fast patch :) I can see the `usb_modeswitch@1-2.service` starting successfully, but modem is still stuck in mass storage mode:
> 
> ```
> jan 19 06:01:15 laptop kernel: usb 1-2: new high-speed USB device number 11 using xhci_hcd
> jan 19 06:01:15 laptop kernel: usb 1-2: New USB device found, idVendor=1bbb, idProduct=f000, bcdDevice=10.00
> jan 19 06:01:15 laptop kernel: usb 1-2: New USB device strings: Mfr=1, Product=2, SerialNumber=3
> jan 19 06:01:15 laptop kernel: usb 1-2: Product: Mobilebroadband
> jan 19 06:01:15 laptop kernel: usb 1-2: Manufacturer: Alcatel
> jan 19 06:01:15 laptop kernel: usb 1-2: SerialNumber: 1234567890ABCDE
> jan 19 06:01:15 laptop kernel: usb-storage 1-2:1.0: USB Mass Storage device detected
> jan 19 06:01:15 laptop kernel: scsi host1: usb-storage 1-2:1.0
> jan 19 06:01:15 laptop systemd[1]: Starting USB_ModeSwitch_1-2...
> jan 19 06:01:15 laptop systemd[1]: usb_modeswitch@1-2.service: Deactivated successfully.
> jan 19 06:01:15 laptop systemd[1]: Finished USB_ModeSwitch_1-2.
> jan 19 06:01:16 laptop kernel: scsi 1:0:0:0: Direct-Access     ONETOUCH KEY40            2.31 PQ: 0 ANSI: 2
> jan 19 06:01:16 laptop kernel: sd 1:0:0:0: Power-on or device reset occurred
> jan 19 06:01:16 laptop kernel: scsi 1:0:0:1: CD-ROM            ONETOUCH KEY40            2.31 PQ: 0 ANSI: 2
> jan 19 06:01:16 laptop kernel: sd 1:0:0:0: [sdb] Media removed, stopped polling
> jan 19 06:01:16 laptop kernel: sd 1:0:0:0: [sdb] Attached SCSI removable disk
> jan 19 06:01:16 laptop kernel: sr 1:0:0:1: Power-on or device reset occurred
> jan 19 06:01:16 laptop kernel: sr 1:0:0:1: [sr0] scsi-1 drive
> jan 19 06:01:23 laptop kernel: usb 1-2: reset high-speed USB device number 11 using xhci_hcd
> jan 19 06:01:31 laptop kernel: usb 1-2: reset high-speed USB device number 11 using xhci_hcd
> jan 19 06:01:31 laptop kernel: sr 1:0:0:1: Attached scsi CD-ROM sr0
> jan 19 06:01:31 laptop kernel: sd 1:0:0:0: Power-on or device reset occurred
> jan 19 06:01:31 laptop kernel: sr 1:0:0:1: Power-on or device reset occurred
> ```
> 
> I tried running the modeswitch manually and it worked:
> 
> ```
> /nix/store/pcnn4niw105s20p90jpibkgp09wa9ni9-usb-modeswitch-2.6.2/bin/usb_modeswitch -v 1bbb -p f000 -V 1bbb -P 0017 -M '5553424312345678000000000000061b000000020000000000000000000000'
> Look for target devices ...
>  No devices in target mode or class found
> Look for default devices ...
>  Found devices in default mode (1)
> Access device 012 on bus 001
> Get the current device configuration ...
> Current configuration number is 1
> Use interface number 0
>  with class 8
> Use endpoints 0x01 (out) and 0x81 (in)
> Looking for active drivers ...
>  OK, driver detached
> Set up interface 0
> Use endpoint 0x01 for message sending ...
> Trying to send message 1 to endpoint 0x01 ...
>  OK, message successfully sent
> Read the response to message 1 (CSW) ...
>  Response successfully read (13 bytes), status 1
> Reset response endpoint 0x81
> Reset message endpoint 0x01
> -> Run lsusb to note any changes. Bye!
> ```

I don't think I would be very helpful with regard to this, as I was not the author of the original patch, and I don't have a good understanding of the code base.  All I did was rebase the old patch which was rejected by `git apply` to the latest `usb-modeswitch` release.  It looks like @thefloweringash authored the patch, and later @nyanloutre had done some work on it.  Perhaps they can take a look at this?  I sincerely apologize for breaking this, in the worst case scenario, if we can't get it fixed by the next Nixpkgs release cycle, I will revert the version back to `2.6.0` which had a working patch.
