From: "RadxaYuntian" <RadxaYuntian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_installer:_sd-image-aarch64:_confusing_split_between_generi?= =?utf-8?q?c_and_Raspberry_Pi=E2=80=93specific_SD_image_modules?=
Date: Fri, 23 Jan 2026 02:52:05 +0000
Message-ID: <482740.c3787879322@nixpkgs.nixlore.dev>
In-Reply-To: <482740@nixpkgs.nixlore.dev>
References: <482740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482740#issuecomment-3787879322
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I developed Radxa `nixos-hardware` modules I initially used `sd-image-aarch64.nix` as a proof of concept. It indeed worked as a generic module for the test device I was using. Though I eventually chose `disko` because upstream U-Boot + systemd-boot is very close to the boot process you get on the x86 desktop space, so it is just way more flexible to use a generic image generator that also works when trying to install from scratch.

I think `sd-image-aarch64.nix` can stay mostly as-is. Not even need to rename, since that would break existing users. Anyone with a more modern platforms with good boot chain (be it upstream U-Boot or EDK2) can just use existing tools like `disko` or `systemd-repart` to configure their SBCs just like a normal desktop PC. The goal is we _don't_ need to treat SBCs specially.

For non UEFI boot chain, `stdboot` is sane enough that I won't complain using, and easy enough for chip vendors to support (or add it ourselves), so there is still value to maintain this boot process to support as many devices as feasible.
