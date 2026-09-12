From: "dump247" <dump247@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/sd-image-aarch64: console=ttyAMA0 claims the Bluetooth UART on the Raspberry Pi boards the image targets
Date: Sat, 12 Sep 2026 20:15:49 +0000
Message-ID: <562651.c5648415583@nixpkgs.nixlore.dev>
In-Reply-To: <562651@nixpkgs.nixlore.dev>
References: <562651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/562651#issuecomment-5648415583
X-GitHub-Login: dump247
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update — I now have the failing-state logs, and they correct the mechanism I inferred above.

On a Raspberry Pi 3B booted from an `sd-image-aarch64` system still carrying the module's default `console=ttyAMA0,115200n8`:

```
$ cat /sys/class/tty/console/active
ttyAMA0 tty0

$ dmesg | grep -iE 'hci|bcm'
Bluetooth: HCI UART driver ver 2.3
Bluetooth: HCI UART protocol H4 registered
Bluetooth: HCI UART protocol BCSP registered
Bluetooth: HCI UART protocol LL registered
Bluetooth: HCI UART protocol Broadcom registered
Bluetooth: HCI UART protocol QCA registered
Bluetooth: HCI UART protocol Marvell registered
hci_uart_bcm serial0-0: supply vbat not found, using dummy regulator
hci_uart_bcm serial0-0: supply vddio not found, using dummy regulator
Bluetooth: hci0: BCM: chip id 94
Bluetooth: hci0: command 0xfc6e tx timeout
Bluetooth: hci0: BCM: Read controller features failed (-110)
```

The serdev child does bind and `hci_uart_bcm` does attach, contrary to what I wrote in the "Inferred, not directly captured" section above. `hci0` is created, and the initial chip id read even succeeds. What fails is everything after it — HCI commands time out with `-110`, `BCM: Read controller features` fails, and the controller never becomes usable.

So the corrected mechanism is contention rather than exclusion. The kernel console and the serdev client are both attached to the same PL011, and the controller's responses are not reliably delivered to the HCI layer.

The conclusion and the fix are unchanged. Removing `console=ttyAMA0,115200n8` and changing nothing else gives a working controller on the same hardware, with `hci0` on the same serdev path reporting its address and chip id.
