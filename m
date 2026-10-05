From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linuxPackages.systemd: init
Date: Mon, 05 Oct 2026 08:27:29 +0000
Message-ID: <569853.rc4182039712@nixpkgs.nixlore.dev>
In-Reply-To: <569853.patch.7d634a56d8db@nixpkgs.nixlore.dev>
References: <569853@nixpkgs.nixlore.dev> <569853.patch.7d634a56d8db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569853#discussion_r4182039712
X-GitHub-Login: Ma27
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

Perhaps a dumb question since I don't have too much experience with this tooling in particular, but the point of mountfsd/nsresourced is to give unprivileged user access to these things, no?

Wouldn't it make sense to run this command as unprivileged user then to assert that this is truly the case?
To me, just depending on an environment variable seems like it's too easy to miss a behavioral change rendering this testcase meaningless.
