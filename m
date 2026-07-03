From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: Nextcloud home directory not automatically created, when specified non-default `home` directory,
Date: Fri, 03 Jul 2026 12:43:49 +0000
Message-ID: <538078.c4876413765@nixpkgs.nixlore.dev>
In-Reply-To: <538078@nixpkgs.nixlore.dev>
References: <538078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538078#issuecomment-4876413765
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `/srv/nextcloud` must first exist. I'd have to manually or using tmpfiles create `/srv/nextcloud`, then ensure the systemd ordering of the mounts and tmpfile creation/checking is correct.

What I don't understand: if Nextcloud would create the directory, how would it make sure the larger disk is mounted? That's not the responsibility of the nextcloud module. So in my view, you need to ensure with some configuration that /srv/nextcloud both exists and a larger disk is mounted.

> Further for me, bindmounts have various systemd unit ordering issues

Can you point me to those, please?

I think having something along the lines of `systemd.services.nextcloud-setup.unitConfig.RequiresMountsFor = "/var/lib/nextcloud/data";` + a mount unit that bind-mounts `/srv/nextcloud` into `/var/lib/nextcloud/data` or something should be enough?

Also, if a mount is what you want anyways, how does Nextcloud creating the mountpoint solve this if it doesn't handle the mount (and I'd argue that this is out of scope for a service module).
