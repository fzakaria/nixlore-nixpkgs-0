From: "Cryolitia" <Cryolitia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_installer:_sd-image-aarch64:_confusing_split_between_generi?= =?utf-8?q?c_and_Raspberry_Pi=E2=80=93specific_SD_image_modules?=
Date: Fri, 23 Jan 2026 08:27:06 +0000
Message-ID: <482740.c3789028302@nixpkgs.nixlore.dev>
In-Reply-To: <482740@nixpkgs.nixlore.dev>
References: <482740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/482740#issuecomment-3789028302
X-GitHub-Login: Cryolitia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for all of your explanation. I absolutely agree with keeping the uboot/extlinux boot  chain.

> I think sd-image-aarch64.nix can stay mostly as-is. Not even need to rename, since that would break existing users. Anyone with a more modern platforms with good boot chain (be it upstream U-Boot or EDK2) can just use existing tools like disko or systemd-repart to configure their SBCs just like a normal desktop PC. The goal is we don't need to treat SBCs specially.

Considering the existing pre-build images, I think it's important to also provide SD card images for UEFI. So that users can just download it and use `dd` for a good start.

How about to do so:

- remove all raspberry-pi specific things (and may move to nixos-hardware)
- adding `sd-image-aarch64-extlinux.nix` and make  `sd-image-aarch64.nix` a deprecated alias of it.
- adding `sd-image-aarch64-efi.nix` for standard UEFI boot chain.
