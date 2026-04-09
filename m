From: "kaynetik" <kaynetik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: completely remove systemd-udev-settle.service
Date: Thu, 09 Apr 2026 05:15:05 +0000
Message-ID: <504510.r4079842223@nixpkgs.nixlore.dev>
In-Reply-To: <504510@nixpkgs.nixlore.dev>
References: <504510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504510#pullrequestreview-4079842223
X-GitHub-Login: kaynetik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Custom units / overlays**

`Requires=` / `Requisite=` / `BindsTo=` can cause the dependent unit to fail if the required unit cannot be loaded. Overlays or modules that assume the upstream unit file still exists in the systemd package will break at build or activation when that file is gone.
_(But I didn't manage to prove it in a lab, so I might be off here?)_

**Internal consistency**

~Dropping `systemd-udev-settle.service` from the imported upstream units list and removing `systemd.services.systemd-udev-settle.restartIfChanged` should happen together - **nothing** in NixOS should reference a unit we no longer ship (including initrd `additionalUpstreamUnits` if it listed this unit).~

**Tests**

~`nixos/tests/misc.nix` starts and waits on `systemd-udev-settle.service` for the mousedev subtest. Once the unit is gone, that subtest will fail unless replaced with something that actually proves udev loaded the module.~ @rnhmjoj
