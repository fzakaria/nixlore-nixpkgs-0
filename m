From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aic8800: init at 4.0+git20250410.b99ca8b6-2
Date: Fri, 16 Jan 2026 19:55:39 +0000
Message-ID: <443520.c3761573816@nixpkgs.nixlore.dev>
In-Reply-To: <443520@nixpkgs.nixlore.dev>
References: <443520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443520#issuecomment-3761573816
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @magicquark Which distro are you using

I am using NixOS, currently 25.11, but it worked with 25.05 too.


> NixOS needs a patch for firmware loading which is https://github.com/deepin-community/aic8800/commit/3a80ff1d5bd3995d97e3daf906422975e047976c . I have only fixed the USB part but not the SDIO part because of the lack of hardware.

Ahh. In my Nix derivation I do this patch.

```bash

postPatch = ''
    substituteInPlace ${driverPath}/SDIO/driver_fw/driver/aic8800/Makefile \
      --replace "export CONFIG_USE_FW_REQUEST = n" "export CONFIG_USE_FW_REQUEST = y"
  '';
```

I also do this to get the firmware files in the correct place.

```bash
 cp -R ${driverPath}/SDIO/driver_fw/fw/aic8800D80/* $out/lib/firmware/
```

I was operating under the assumption that the Deepin source would work for all three interfaces. Thank you for clarifying the current status.
