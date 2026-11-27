From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Add `rules` attrset option
Date: Fri, 27 Nov 2026 20:42:42 +0000
Message-ID: <589625.rc4723498276@nixpkgs.nixlore.dev>
In-Reply-To: <589625.rc4646937752@nixpkgs.nixlore.dev>
References: <589625@nixpkgs.nixlore.dev> <589625.rc4646937752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589625#discussion_r4723498276
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/udev.nix b/nixos/modules/services/hardware/udev.nix
> @@ -22,11 +23,6 @@ let
> [...]
>    };
>  
> -  nixosRules = ''
> -    # Needed for gpm.
> -    SUBSYSTEM=="input", KERNEL=="mice", TAG+="systemd"
> -  '';
> -
>    nixosInitrdRules = ''

This is turning out to be _much_ more complex than the original change. I have to figure out where the initrd ends up in the VM, if anywhere. There's no `/boot` directory, and `find / -name '*initrd*'` on the VM doesn't print anything. And if the initrd does not end up on the VM, how do I test the initrd contents?
