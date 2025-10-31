From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: add support for `boot.loader.efi.installDeviceTree`
Date: Fri, 31 Oct 2025 08:28:57 +0000
Message-ID: <439700.c3471840424@nixpkgs.nixlore.dev>
In-Reply-To: <439700@nixpkgs.nixlore.dev>
References: <439700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439700#issuecomment-3471840424
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jmbaur So, to summarize, the suggestion is mainly to rename the option to `boot.loader.loadDeviceTree` and share it among boot loader implementations that support device trees?

One issue I see is the default value for the option. The default for `systemd-boot` is not the correct default for all boot loaders. In particular, I'm thinking of `generic-extlinux-compatible`. Unlike `systemd-boot` (and presumably `grub`), we set up `generic-extlinux-compatible` with a whole *directory* of DTBs that u-boot can choose from at runtime. The fact that `systemd-boot` needs a specific one specified is why it requires `hardware.deviceTree.name` to be set.

So I think really the default for the option should be `false`, and each boot loader module should include its own `config.boot.loader.loadDeviceTree = lib.mkDefault ...` setting according to what it actually supports. And finally, we probably want to avoid scenarios where `loadDeviceTree` is set to `true` but the boot loader doesn't support it. We can fix that by adding a hidden and internal option like `boot.loader.supportsLoadingDeviceTree` that the boot loader modules set to `true`, and an assertion on `config.boot.loader.loadDeviceTree -> config.boot.loader.supportsLoadingDeviceTree`.

#403746 and #446563 will both need adjusting, of course.
