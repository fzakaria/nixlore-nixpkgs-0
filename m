From: "jonhermansen" <jonhermansen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] limine: 9.5.1 -> 9.5.4
Date: Thu, 07 Aug 2025 15:29:29 +0000
Message-ID: <431757.r3097688638@nixpkgs.nixlore.dev>
In-Reply-To: <431757@nixpkgs.nixlore.dev>
References: <431757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431757#pullrequestreview-3097688638
X-GitHub-Login: jonhermansen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I tested effectively the same changes by using `nixpkgs.overlays`

Switched from systemd-boot to limine, enabled secureBoot also:

```
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.limine.enable = true;
  boot.loader.limine.secureBoot.enable = true;
  #boot.loader.systemd-boot.enable = true;
```

Enrolled my keys and I'm able to boot both with and without secure boot!

```
Installed:      ✓ sbctl is installed
Owner GUID:     8799f175-a423-41dc-a7e1-e3c6721ff65e
Setup Mode:     ✓ Disabled
Secure Boot:    ✓ Enabled
Vendor Keys:    builtin-db builtin-db builtin-db builtin-db builtin-KEK builtin-KEK builtin-PK
Firmware:       ‼ Your firmware has known quirks
                - FQ0001: Defaults to executing on Secure Boot policy violation (CRITICAL)
                  https://github.com/Foxboron/sbctl/wiki/FQ0001
```

Just to note, I confirmed that Limine was upgraded because the version "9.5.4" displays in the boot menu.

Reviewed-by: jonhermansen <jonhermansen@users.noreply.github.com>
