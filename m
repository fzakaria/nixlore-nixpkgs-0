From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mudita-center: init at 3.2.0
Date: Tue, 03 Mar 2026 18:04:04 +0000
Message-ID: <446727.c3992713142@nixpkgs.nixlore.dev>
In-Reply-To: <446727@nixpkgs.nixlore.dev>
References: <446727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446727#issuecomment-3992713142
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does this package work? I am trying it and I am not able to connect to my device. Some observations:
- `lsusb` is required
```
info: [[{"path":"/dev/ttyACM0","manufacturer":"Mudita","serialNumber":"LD20241012983","pnpId":"usb-Mudita_Kompakt_LD20241012983-if01","vendorId":"3310","productId":"2012"},{"path":"/dev/ttyS0"},{"path":"/dev/ttyS1"},{"path":"/dev/ttyS2"},{"path":"/dev/ttyS3"}]] {"metadata":{"muditaCenterVersion":"3.2.0"}}
Error: Command failed: lsusb
/bin/sh: line 1: lsusb: command not found

Stderr: /bin/sh: line 1: lsusb: command not found

Error: Command failed: lsusb
/bin/sh: line 1: lsusb: command not found

    at ChildProcess.exithandler (node:child_process:430:12)
    at ChildProcess.emit (node:events:513:28)
    at maybeClose (node:internal/child_process:1091:16)
    at Socket.<anonymous> (node:internal/child_process:449:11)
    at Socket.emit (node:events:513:28)
    at Pipe.<anonymous> (node:net:322:12) {
  code: 127,
  killed: false,
  signal: null,
  cmd: 'lsusb'
}
```
- It needs permission to open `/dev/ttyACM0`
```
info: API_DEVICE adapter - connect: /dev/ttyACM0 {"metadata":{"muditaCenterVersion":"3.2.0"}}
[Error: Error: Permission denied, cannot open /dev/ttyACM0]
info: {
  "event": "device-protocol/device-connect-failed",
  "payload": {
    "path": "/dev/ttyACM0",
    "manufacturer": "Mudita",
    "serialNumber": "LD20241012983",
    "pnpId": "usb-Mudita_Kompakt_LD20241012983-if01",
    "vendorId": "3310",
    "productId": "2012",
    "id": "LD20241012983",
    "deviceType": "APIDevice"
  }
} {"metadata":{"muditaCenterVersion":"3.2.0"}}
```
Even after adding `usbutils` to a shell and replicating the steps from the linked issue, I am able to see the device but it still gives errors when trying to connect. Am I doing something wrong?

EDIT: [I was able to get it to work](https://codeberg.org/wolfangaukang/nix-agordoj/commit/91fcb2bedab56246f7c3a9b8e23ed0b145a222f8). I still see the issue where you cannot click the Ok button when trying to give access to USB, but after leaving the prompts and clicking in `Try Again`, the application shows the phone info.

For issue 1 `usbutils` needs to be wrapped in the prefix, while for issue 2 a udev rule needs to be created.
