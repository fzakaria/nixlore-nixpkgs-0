From: "CompEng0001" <CompEng0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Wed, 21 Oct 2026 14:11:24 +0000
Message-ID: <575192.c6318192258@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6318192258
X-GitHub-Login: CompEng0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another affected module: evdi (DisplayLink).

After updating my flake, nixos-rebuild switch fails during kernel module aggregation with a missing .ko.cer file.

**Environment:**

- NixOS unstable (26.11)

- nixpkgs revision: 02c087f

- Kernel: 6.18.57 (upgrading from 6.18.39)

- External module: evdi (DisplayLink)

**Error**
```
error: Cannot build '/nix/store/ka6ansx8638km41645gdkxnpjf08a4r6-linux-6.18.57-modules.drv'.
       Reason: builder failed with exit code 123.

       Last 5 log lines:
       > structuredAttrs is enabled
       > created 183 symlinks in user environment
       > structuredAttrs is enabled
       > kernel version is 6.18.57
       > cat: kernel/drivers/gpu/drm/evdi/evdi.ko.cer: No such file or directory
```

This appears to be the same module certificate aggregation issue affecting other out-of-tree kernel modules.

It looks like linuxPackages.evdi may also need its module installation process updated to generate the expected certificate file through Kbuild's modules_install target.
