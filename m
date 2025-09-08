From: "phodina" <phodina@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nrfutil: 7.13.0 -> 8.1.1, package all installables
Date: Mon, 08 Sep 2025 21:13:50 +0000
Message-ID: <440671.c3268041508@nixpkgs.nixlore.dev>
In-Reply-To: <440671@nixpkgs.nixlore.dev>
References: <440671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440671#issuecomment-3268041508
X-GitHub-Login: phodina
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Almost but with small fix it works ;-)

```
result/bin/nrfutil device device-info
serial_number: XXXXXXXXXX
	boardVersion: PCA10156
	deviceFamily: NRF54L_FAMILY
	deviceName: nRF54L15
	deviceVersion: NRF54L15_xxAA_REV2
	jlinkObFirmwareVersion: J-Link OB-nRF5340-NordicSemi compiled Feb 11 2025 17:15:35
```

I had to add the symlink to the binary as it's located under `lib` but the path is searched under `bin`. Feel free to move it or reuse the symlink approach.

```
      wrapProgram $out/bin/nrfutil ${wrapProgramArgs}

      # Just symlink plugin-probe-worker into bin
      ln -s $out/lib/nrfutil-device/plugin-probe-worker $out/bin/plugin-probe-worker
```

One additonal thing is HW access to USB. It fails on the permissions of device it attempts to access.

Best would be to install the `udev` rules from JLink `segger-jlink-810/lib/udev/rules.d/99-jlink.rules`

@h7x4  Thanks for making this tool working under Nixos!
