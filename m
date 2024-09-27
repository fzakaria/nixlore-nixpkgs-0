From: "marmarek" <marmarek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/33] Qubes packages (Its alive!)
Date: Fri, 27 Sep 2024 01:27:07 +0000
Message-ID: <341215.rc1777902746@nixpkgs.nixlore.dev>
In-Reply-To: <341215.rc1777858220@nixpkgs.nixlore.dev>
References: <341215@nixpkgs.nixlore.dev> <341215.rc1777858220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341215#discussion_r1777902746
X-GitHub-Login: marmarek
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

> qubes expects adminvm to have name == dom0 with no ability to change it

Right... I know it's stupid, but unfortunately it's hardcoded in too many places right now...
