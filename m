From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/udev: Add `rules` attrset option
Date: Sat, 21 Nov 2026 14:56:40 +0000
Message-ID: <589625.rc4653262109@nixpkgs.nixlore.dev>
In-Reply-To: <589625.rc4646937752@nixpkgs.nixlore.dev>
References: <589625@nixpkgs.nixlore.dev> <589625.rc4646937752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589625#discussion_r4653262109
X-GitHub-Login: r-vdp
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

You can keep the existing option and change its type to `lib.types.coercedTo` that converts from the current type to the structured one.
I'm not sure we'd want a list of strings though, I'd expect that we'd have the same attrset type as the stage2 version.
