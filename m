From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor sprint
Date: Sat, 12 Sep 2026 07:55:20 +0000
Message-ID: <535319.c5644584170@nixpkgs.nixlore.dev>
In-Reply-To: <535319@nixpkgs.nixlore.dev>
References: <535319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535319#issuecomment-5644584170
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah /var/lib/crowdsec is a symlink on my side. This changed with this new version?

Yes, because it was too painful to let `/var/lib/crowdsec` be created by systemd since you also need to access those files through the cli.

>  I would add a warning.

> Normally it is save to delete `/var/lib/crowdsec` correct? Only generated content is here?

As far as I know, yes, it's save to delete `/var/lib/crowdsec` however there isn't only generated content: There's also its local database probabaly the data for the `cscli metrics` output for example.

> But to be safe I would NOT delete anything by default.

valid :+1:

hm... fair, I'll add a warning which can be disabled in the config by a boolean.
