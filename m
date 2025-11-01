From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: add support for `boot.loader.efi.installDeviceTree`
Date: Sat, 01 Nov 2025 21:32:06 +0000
Message-ID: <439700.c3476863374@nixpkgs.nixlore.dev>
In-Reply-To: <439700@nixpkgs.nixlore.dev>
References: <439700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439700#issuecomment-3476863374
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In fact, i would prefer to make boot.loader.loadDeviceTree an internal option that equals to with config.hardware.deviceTree; enable && name != null.

No, because that's not correct for other boot loaders. Plus, at that point it's just an unnecessary alias.

Maybe it should be like this: Instead of having `boot.loader.loadDeviceTree`, we *only* have `hardware.deviceTree.enable`. Then we have an internal option `boot.loader.supportsDeviceTree`, which the boot loader module sets to `true` if it can support it. The `hardware.deviceTree` module then has `assertions = [ { assertion =  config.hardware.deviceTree.enable -> config.boot.loader.supportsDeviceTree; ... } ];`. Now the boot loader module can interpret `hardware.deviceTree.*` however it wants. `systemd-boot` can assert `assertion = config.hardware.deviceTree.name != null;`, and `generic-extlinux-compatible` can accept more broad circumstances like it currently does.
