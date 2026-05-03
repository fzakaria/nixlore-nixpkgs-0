From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild-ng: failure to copy the boot kernel image in the boot partition is not detected
Date: Sun, 03 May 2026 20:41:11 +0000
Message-ID: <500035.c4367127031@nixpkgs.nixlore.dev>
In-Reply-To: <500035@nixpkgs.nixlore.dev>
References: <500035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/500035#issuecomment-4367127031
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Re-running sudo nixos-rebuild boot didn’t rebuild anything and returned success.

This is because [systemd-boot-loader.py](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py) doesn't overwrite a file on the ESP if it already exists.

> the program ended without signaling any problem (at least, not in a manner visible to the user).

I'm not sure how much the boot loader installer script can really do here. We kind of have to rely on the filesystem to work correctly (and it seems like it didn't here).
