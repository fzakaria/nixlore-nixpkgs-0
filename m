From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Sat, 17 Oct 2026 15:27:43 +0000
Message-ID: <575192.c6235759112@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6235759112
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report. This is a bug in the `linuxPackages.acpi_call` and `linuxPackages.zenpower` packaging; they’re not going through the Kbuild module installation flow. That also means they weren’t getting compressed before.

`linuxPackages.acpi_call` has an [upstream `install` target](https://github.com/nix-community/acpi_call/blob/v1.2.2/Makefile#L13-L14) that passes through to the Kbuild `modules_install`, so it just needs to add `"INSTALL_MOD_PATH=${placeholder "out"}"` to its `makeFlags`, drop the explicit `install(1)` of the module, and move the additional one to `postInstall`. (It may also want `"DEPMOD=true"` to silence a warning, although perhaps we should put that in the global `kernelModuleMakeFlags`.) cc @7c6f434c @Mic92 as maintainers.

`linuxPackages.zenpower` needs `kernelModuleMakeFlags` in its `makeFlags` along with the same changes to it as `linuxPackages.acpi_call`. The upstream Makefile doesn’t expose the Kbuild `install_modules` target, so in addition to those, it’ll have to set `installTargets = [ "modules_install" ];` and `installFlags = [ "-C" "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" "M=$(PWD)" ];`. cc @alexbakker @Artturin as maintainers.
