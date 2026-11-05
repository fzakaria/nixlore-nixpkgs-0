From: "dark-siders" <dark-siders@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portprotonqt: init at 1.5.0
Date: Thu, 05 Nov 2026 17:29:48 +0000
Message-ID: <575244.c6664703526@nixpkgs.nixlore.dev>
In-Reply-To: <575244@nixpkgs.nixlore.dev>
References: <575244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575244#issuecomment-6664703526
X-GitHub-Login: dark-siders
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The [AUR package](https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=portprotonqt) has stuff like curl, cabextract, etc. We should probably put those here as runtimeInputs.
> 
> Otherwise, been testing the package and it's working well. Thanks for packaging it!

Hello! Thanks for testing!

Good point. The package wraps a Python script rather than using writeShellApplication, so the equivalent of runtimeInputs here is extending the wrapper's PATH with lib.makeBinPath. Added the following:

PortProton / Winetricks side (bundled start.sh and functions_helper):
- curl, p7zip, cabextract, unzip, zstd, squashfs-tools, psmisc
  (downloading Proton/Winetricks components, unpacking .7z/.zip/.exe, tar -I zstd, legacy prefix backups, killall)

App side (Python subprocess calls):
- util-linux (lsblk, lscpu), mesa-demos (glxinfo), desktop-file-utils (update-desktop-database), exiftool, fontconfig (fc-list)
  (drive/CPU info, GPU info, desktop shortcut integration, cover art metadata, MangoHud font list)

Kept out on purpose: unrar, because it is unfree and 7z already handles RAR; and pulseaudio (pactl), since the audio tab degrades gracefully — happy to add it if you prefer parity with the AUR package.

Note that tar, xz, gzip, file, findutils, gawk, grep, pciutils and procps are already present in the steam-run FHS environment, so they don't need to be listed.
