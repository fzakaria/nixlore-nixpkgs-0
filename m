From: "benys" <benys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: iwlwifi: firmware load issues; wifi interface not appearing in nmcli
Date: Wed, 29 Oct 2025 07:39:30 +0000
Message-ID: <454246.c3460205586@nixpkgs.nixlore.dev>
In-Reply-To: <454246@nixpkgs.nixlore.dev>
References: <454246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454246#issuecomment-3460205586
X-GitHub-Login: benys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a similar problem. I believe that problem started with kernel 6.17.x.

```
[    1.932859] iwlwifi 0000:00:14.3: Detected crf-id 0x401410, cnv-id 0x80400 wfpm id 0x80000020
[    1.932903] iwlwifi 0000:00:14.3: PCI dev 51f1/4090, rev=0x370, rfid=0x2010d000
[    1.932906] iwlwifi 0000:00:14.3: Detected Intel(R) Wi-Fi 6E AX211 160MHz
[    1.933007] iwlwifi 0000:00:14.3: Direct firmware load for iwlwifi-so-a0-gf-a0-89.ucode failed with error -2
[    1.933010] iwlwifi 0000:00:14.3: no suitable firmware found!
[    1.933011] iwlwifi 0000:00:14.3: iwlwifi-so-a0-gf-a0-89 is required
[    1.933012] iwlwifi 0000:00:14.3: check git://git.kernel.org/pub/scm/linux/kernel/git/firmware/linux-firmware.git
```

My workaround was - pin to previous kernel like this:
```
boot.kernelPackages = pkgs.linuxPackages_6_16
```
or
```
boot.kernelPackages = pkgs.linuxPackages_6_12
```

With this pinning, all staff worked, without any other modification.
