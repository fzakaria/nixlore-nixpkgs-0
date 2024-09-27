From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Fri, 27 Sep 2024 00:02:28 +0000
Message-ID: <341215.rc1777861987@nixpkgs.nixlore.dev>
In-Reply-To: <341215.rc1777858220@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev> <341215.rc1777858220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#discussion_r1777861987
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qubes-dom0.nix b/nixos/modules/virtualisation/qubes-dom0.nix
> @@ -0,0 +1,348 @@
> [...]
> +  #   Qubes memory manager overrides max memory of dom0 with
> +  #   total memory available, you need to set memory limit for it.
> +  #   I have no idea what writes this memory limit in QubesOS, but
> +  #   it can be set manually:
> +  #   `run0 xenstore-write /local/domain/0/memory/static-max 100000000`
> +  #   Note that the standard `xl mem-set` doesn't work for that, as it
> +  #   uses /vm/uuid/memory field instead.
> +  # FIXME: Permanent solution needed.

The Xen module is enabled [here](https://github.com/NixOS/nixpkgs/pull/341215/files#diff-9abfaa3b06166d20084f02a1d2bda37f9e492a2c7b017b72a37d017c0141171cR298), and that in turn enables the `xen-init-dom0` systemd service [here](https://github.com/NixOS/nixpkgs/blob/c6b2d0f9ade2f273e31b72c2acfef1cc1db752b6/nixos/modules/virtualisation/xen-dom0.nix#L832-L835).

Well, that's what should happen. In theory. It works with vanilla Xen.
