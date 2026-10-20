From: "camini" <camini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linux: aggregateModules fails when external kernel modules lack .ko.cer files
Date: Tue, 20 Oct 2026 09:50:37 +0000
Message-ID: <575192.c6288229440@nixpkgs.nixlore.dev>
In-Reply-To: <575192@nixpkgs.nixlore.dev>
References: <575192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575192#issuecomment-6288229440
X-GitHub-Login: camini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two more affected packages: hid-fanatecff and new-lg4ff (follow-up to my xpad-noone comment above)

Same context: nixpkgs 09063bd1f2b36fd9fd793c36dfade7bd40a93dfc (2026-10-17), linux_6_18 (6.18.57), module aggregated with aggregateModules the way nixos/modules/system/boot/kernel.nix does it.

linuxPackages.hid-fanatecff (0.2.3) builds, but its output has no .ko.cer, so aggregation fails:

It passes kernelModuleMakeFlags, but the upstream Makefile’s install target just does cp hid-fanatec.ko ${MODULEDIR} rather than going through Kbuild’s modules_install.

linuxPackages.new-lg4ff (0.5.0) doesn’t build at all. It fails in configurePhase:

Its preConfigure expands kernelModuleMakeFlags into makeFlagsArray+=( ... ) via builtins.concatStringsSep, and that list contains cmd_sign=...$(space)$@, which looks like what bash is trying to run as a command. I haven’t confirmed this beyond the log.

I couldn’t find existing issues or PRs for either (searched fanatecff, new-lg4ff, lg4ff since 2026-10-08, so the search is narrow).
