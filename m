From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/repart-verity-store: expose data corruption on xhci
Date: Thu, 11 Dec 2025 20:40:31 +0000
Message-ID: <469968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469968
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opening as a pull request, but this is mostly a bug report.

When booting a dm-verity backed image on a USB drive, the kernel will report data corruption:
```
vm-test-run-appliance-repart-image-verity-store-usb> machine # [    3.989316] systemd[1]: Starting NixOS Activation...
vm-test-run-appliance-repart-image-verity-store-usb> machine # [    4.159470] device-mapper: verity: 8:3: metadata block 111718 is corrupted
vm-test-run-appliance-repart-image-verity-store-usb> machine # [    4.163204] device-mapper: verity: 8:3: metadata block 111719 is corrupted
vm-test-run-appliance-repart-image-verity-store-usb> machine # [    4.164262] device-mapper: verity: 8:3: metadata block 111719 is corrupted
vm-test-run-appliance-repart-image-verity-store-usb> machine # [    4.165916] device-mapper: verity: 8:3: metadata block 111719 is corrupted
vm-test-run-appliance-repart-image-verity-store-usb> machine # [    4.047041] systemd[1]: initrd-nixos-activation.service: Main process exited, code=dumped, status=7/BUS
```

It might not necessarily reproduce every time, it usually takes 2-3 attempt to reproduce.

This only appears to be the case on XHCI (XHCI=usb3, could not reproduce on EHCI (usb2)).

I can't observe any corruption when using `veritysetup verify`. I tend to believe this is a kernel bug, but I'm open to suggestions.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/469968
base-commit: dd45140a99c89d90a65ed2fcdd6dcadd42dccea9
