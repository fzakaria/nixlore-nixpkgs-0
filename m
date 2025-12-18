From: "depeo" <depeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xone: 0.5.0 Fail to load firmware xone_dongle_02e6.bin
Date: Thu, 18 Dec 2025 20:12:38 +0000
Message-ID: <471331.c3672055149@nixpkgs.nixlore.dev>
In-Reply-To: <471331@nixpkgs.nixlore.dev>
References: <471331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471331#issuecomment-3672055149
X-GitHub-Login: depeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tip about rename the bin file, here is an overlay that worked for me, if anyone is interested
```
final: prev: {
  xow_dongle-firmware = prev.xow_dongle-firmware.overrideAttrs (old: {
    installPhase = ''
      install -Dm644 xow_dongle.bin $out/lib/firmware/xow_dongle.bin
      install -Dm644 xow_dongle_045e_02e6.bin $out/lib/firmware/xone_dongle_02e6.bin
    '';
  });
}
```
