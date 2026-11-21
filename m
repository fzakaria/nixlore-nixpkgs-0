From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Add `rules` attrset option
Date: Sat, 21 Nov 2026 12:56:55 +0000
Message-ID: <589625.rc4652575698@nixpkgs.nixlore.dev>
In-Reply-To: <589625.rc4646937752@nixpkgs.nixlore.dev>
References: <589625@nixpkgs.nixlore.dev> <589625.rc4646937752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589625#discussion_r4652575698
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

I was hoping to do that in a separate PR, since it will change the type of `boot.initrd.services.udev.rules`. Unless merging options of type string + list of string works automagically. What do you think?
