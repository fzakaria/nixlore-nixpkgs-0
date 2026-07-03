From: "idoc1923" <idoc1923@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/nextcloud: Nextcloud home directory not automatically created, when specified non-default `home` directory,
Date: Fri, 03 Jul 2026 11:56:05 +0000
Message-ID: <538078.c4875853959@nixpkgs.nixlore.dev>
In-Reply-To: <538078@nixpkgs.nixlore.dev>
References: <538078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/538078#issuecomment-4875853959
X-GitHub-Login: idoc1923
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My expectation was that `nextcloud` for NixOS would handle its' directory dependencies automatically no matter where `home` is specified, so I don't have to maintain a separate`systemd-tmpfile` ruleset, or manually run folder-creation commands. I prefer to keep my config as small and dependent on defaults as possible, to make it easy for my family to maintain in the future.

My OS root drive with `/var/lib` on it is too small for my needs, hence I can't have nextcloud on this drive. I'd rather not mount my "big" drive at /var/lib, because it picks up too many unnecessary cache/transient state directorieslike `fwupd` or `chrony`, which tends to eats up a not-insignificant amount of storage space from my needs and clutters the file organisation.

Using a bind-mount runs into 2 issues:
1. same chicken-and-egg problem; If I want a bindmount at ``/var/lib/nextcloud` that resolves to `/srv/nextcloud`, `/srv/nextcloud` must first exist. I'd have to manually or using tmpfiles create `/srv/nextcloud`, then ensure the systemd ordering of the mounts and tmpfile creation/checking is correct. (I never managed to get this right, and it made configuration much more complex). This is still just as complex and manual as the previous options anyway.

2. Permission issues: If I, through tmpfiles, create `/srv/nextcloud` then bindmount it at `/var/lib/nextcloud`, it takes on ownership `root:root` after the next reboot, seemingly, which breaks Nextcloud, since it expects `nextcloud:nextcloud`.
From my research, this is a limitation of bindmounts. the only way to specify permission/ownership when doing bindmounts is using BindFS, but this again seems too complex.
I could do a bindmount, then use `systemd-tmpfiles` to set the ownership permissions properly, but this also seems too complex. 
Further for me, bindmounts have various systemd unit ordering issues. Attempting to solve this is a rabbit hole I can't afford right now.

> Personally, I regret having accepted that patch given the amount of support this brings.

Maybe it would be best to document this dependency on the settings for `home`. I.e "path must exist before being used."

I realise there are technically good workarounds I *could* use, but I'm wary of adding more complexity to solve a seemingly simple problem. If nothing else maybe this just helps to publically document the caveats and unintuitive edgecases around how this module deals with directories. If there isn't a good solution for this I'll just bite the bullet and use a workaround.
