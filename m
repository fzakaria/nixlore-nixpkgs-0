From: "pmenke-de" <pmenke-de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sdrplay: fix missing udev rules (#472729)
Date: Tue, 23 Dec 2025 16:52:55 +0000
Message-ID: <472818.c3687316577@nixpkgs.nixlore.dev>
In-Reply-To: <472818@nixpkgs.nixlore.dev>
References: <472818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472818#issuecomment-3687316577
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa
It's doable. Somewhere in their script they do:
```sh
#[...]
if [ -d "/etc/udev" ]; then
    echo -n "Udev directory found, adding rules..."
    sudo bash -c 'cat > /etc/udev/rules.d/66-sdrplay.rules' << EOF
SUBSYSTEM=="usb",ENV{DEVTYPE}=="usb_device",ATTRS{idVendor}=="1df7",ATTRS{idProduct}=="2500",MODE:="0666"
SUBSYSTEM=="usb",ENV{DEVTYPE}=="usb_device",ATTRS{idVendor}=="1df7",ATTRS{idProduct}=="3000",MODE:="0666"
SUBSYSTEM=="usb",ENV{DEVTYPE}=="usb_device",ATTRS{idVendor}=="1df7",ATTRS{idProduct}=="3010",MODE:="0666"
SUBSYSTEM=="usb",ENV{DEVTYPE}=="usb_device",ATTRS{idVendor}=="1df7",ATTRS{idProduct}=="3020",MODE:="0666"
SUBSYSTEM=="usb",ENV{DEVTYPE}=="usb_device",ATTRS{idVendor}=="1df7",ATTRS{idProduct}=="3030",MODE:="0666"
SUBSYSTEM=="usb",ENV{DEVTYPE}=="usb_device",ATTRS{idVendor}=="1df7",ATTRS{idProduct}=="3050",MODE:="0666"
SUBSYSTEM=="usb",ENV{DEVTYPE}=="usb_device",ATTRS{idVendor}=="1df7",ATTRS{idProduct}=="3060",MODE:="0666"
EOF
    sudo chmod 644 /etc/udev/rules.d/66-sdrplay.rules
#[...]
```
Without too much knowledge about AWK scripts and with some help of ChatGPT I prepared this alternative:
[sdrplay-rules.awk](https://github.com/pmenke-de/nixpkgs/blob/2f425aa03b7f63c4cd774b39b87fe1ee3e856e87/pkgs/by-name/sd/sdrplay/sdrplay-rules.awk), **Diff**: https://github.com/NixOS/nixpkgs/compare/master...pmenke-de:nixpkgs:sdrplay-udev-fix-472729-2

I tried to be restrictive to
 * only allow `idProduct` in the udev-rules to vary
 * error out, if no rules are found

This should allow for new hardware to be added during package updates, without manual intervention. I can't think of other use-cases right now.

If this solution matches your expectation, I can update this PR branch with the new commit.
