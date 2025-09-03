From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/iso-image: add support for `boot.loader.efi.installDeviceTree`
Date: Wed, 03 Sep 2025 17:01:08 +0000
Message-ID: <439700.c3250049840@nixpkgs.nixlore.dev>
In-Reply-To: <439700@nixpkgs.nixlore.dev>
References: <439700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439700#issuecomment-3250049840
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds like the concern here is with putting the option in the `efi` option attr path. Would `boot.loader.installDeviceTree` work out better in your opinion? Since it is not strictly tied to efi. I haven't read over the entire grub dtb PR yet, but it sounds like if you install the dtb to /boot instead of depending on /nix/store being available at this point in time (same as what's done for kernel and initrd, IIRC), then the option being at that generic attr path fits better.
