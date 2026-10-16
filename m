From: "kohane27" <kohane27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libldac-dec: wireplumber crashes when receiving ldac audio over bluetooth
Date: Fri, 16 Oct 2026 11:11:22 +0000
Message-ID: <511056.c6214229592@nixpkgs.nixlore.dev>
In-Reply-To: <511056@nixpkgs.nixlore.dev>
References: <511056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/511056#issuecomment-6214229592
X-GitHub-Login: kohane27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not OP but I can confirm that it's working with PipeWire 1.6.9 on NixOS unstable and Sony WH-1000XM6:

```sh
➜ pactl list sinks | rg 'Name:|Description:|api.bluez5.codec'
	Name: alsa_output.pci-0000_c1_00.6.analog-stereo
	Description: Ryzen HD Audio Controller Analog Stereo
	Name: bluez_output.80_99_E7_EF_B6_B2.1
	Description: WH-1000XM6
		api.bluez5.codec = "ldac"
```

Re-enabled LDAC and verified `api.bluez5.codec = "ldac"`; playback works. Thank you so much for the fix! It was broken for at least 7 months.
