From: "atimofeev" <atimofeev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xone: 0.5.0 Fail to load firmware xone_dongle_02e6.bin
Date: Mon, 05 Jan 2026 12:12:00 +0000
Message-ID: <471331.c3710181305@nixpkgs.nixlore.dev>
In-Reply-To: <471331@nixpkgs.nixlore.dev>
References: <471331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471331#issuecomment-3710181305
X-GitHub-Login: atimofeev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my case, there was a need to rename both firmware files, as it was failing to load `xone_dongle_02fe.bin` for the original dongle.
```nix
_final: prev: {
  xow_dongle-firmware = prev.xow_dongle-firmware.overrideAttrs (_old: {
    installPhase = ''
      install -Dm644 xow_dongle.bin $out/lib/firmware/xone_dongle_02fe.bin
      install -Dm644 xow_dongle_045e_02e6.bin $out/lib/firmware/xone_dongle_02e6.bin
    '';
  });
}
````

Now both original and aliexpress dongles are working as expected.
