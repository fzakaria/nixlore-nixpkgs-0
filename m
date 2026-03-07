From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trezord: systemd unit crashes when device is not plugged in
Date: Sat, 07 Mar 2026 04:03:15 +0000
Message-ID: <434125.c4015478721@nixpkgs.nixlore.dev>
In-Reply-To: <434125@nixpkgs.nixlore.dev>
References: <434125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/434125#issuecomment-4015478721
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is a workaround that fixes the issue:
```nix
services.trezord.enable = true;

systemd.services.trezord.wantedBy = lib.mkForce [];

services.udev.extraRules = let
  vendor = "...";
  product = "...";
in ''
  # trezor: start when connected
  ACTION=="add", SUBSYSTEMS=="usb", ATTRS{idVendor}=="${vendor}", ATTRS{idProduct}=="${product}", TAG+="systemd", ENV{SYSTEMD_WANTS}+="trezord.service"
'';
```
I'll close this since it is confirmed to be an upstream issue.
