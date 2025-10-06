From: "martinfarnan" <martinfarnan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: picoscope: Unsupported device
Date: Mon, 06 Oct 2025 20:57:16 +0000
Message-ID: <429209.c3374087627@nixpkgs.nixlore.dev>
In-Reply-To: <429209@nixpkgs.nixlore.dev>
References: <429209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429209#issuecomment-3374087627
X-GitHub-Login: martinfarnan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was testing the new update on a different computer and it was not recognising the picoscope, adding the following to my configuration.nix fixed it.

```
# extra rules for picoscope 3206B support
  services.udev.extraRules = ''
  SUBSYSTEM=="usb", ATTR{idVendor}=="0ce9", ATTR{idProduct}=="1012", TAG+="uaccess", MODE="0664",
 GROUP="plugdev"
  '';
```
So...I think the udev rules need to be added to the latest picoscope nix configuration files (7.2.6.7136 X64 - Early Access)

the 1012 portion of the above udev rules will need to be changed for the 2000series.  See http://www.linux-usb.org/usb.ids and it looks like it should be 1007.  So try adding the following 

```
  services.udev.extraRules = ''
  SUBSYSTEM=="usb", ATTR{idVendor}=="0ce9", ATTR{idProduct}=="1007", TAG+="uaccess", MODE="0664",
 GROUP="plugdev"
  '';
```
