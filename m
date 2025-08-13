From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hardware.deviceTree: mention nixos-hardware for a better raspberrypi implementation
Date: Wed, 13 Aug 2025 09:38:40 +0000
Message-ID: <432917.c3183005043@nixpkgs.nixlore.dev>
In-Reply-To: <432917@nixpkgs.nixlore.dev>
References: <432917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/432917#issuecomment-3183005043
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe just write the dtsText, which is not complicate for your case
```
/dts-v1/;
/plugin/;

/ {

	compatible = "brcm,bcm2835";

	fragment@0 {
		target = <&i2cbus>;
		__overlay__ {
			#address-cells = <1>;
			#size-cells = <0>;

			ds1307: ds1307@68 {
				compatible = "dallas,ds1307";
				reg = <0x68>;
			};
		};
	};
};
```
I dont have rpi boards to test this overlay, not sure if it works for you.
