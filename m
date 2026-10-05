From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxPackages.systemd: init
Date: Mon, 05 Oct 2026 09:54:45 +0000
Message-ID: <569853.rc4182725191@nixpkgs.nixlore.dev>
In-Reply-To: <569853.rc4182039712@nixpkgs.nixlore.dev>
References: <569853@nixpkgs.nixlore.dev> <569853.rc4182039712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569853#discussion_r4182725191
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/systemd-nsresourced-mountfsd.nix b/nixos/tests/systemd-nsresourced-mountfsd.nix
> @@ -0,0 +1,68 @@
> [...]
> +        )
> +        # SYSTEMD_USE_MOUNTFSD forces systemd-dissect to go through
> +        # systemd-mountfsd (and systemd-nsresourced) instead of mounting the
> +        # image locally.
> +        # NOTE: image-policy should be restricted but I failed to do so.
> +        machine.succeed(
> +            "SYSTEMD_USE_MOUNTFSD=1 systemd-dissect "
> +            "--image-policy='*' --mtree /var/tmp/ddi.raw"

I'd go with a baby step for now, I agree with you that the end goal is to test these things truly unprivileged. At the same time, there's too many inflights things.
