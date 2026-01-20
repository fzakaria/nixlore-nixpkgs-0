From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/php-fpm: socket activate all units
Date: Tue, 20 Jan 2026 04:29:41 +0000
Message-ID: <481526.c3770989525@nixpkgs.nixlore.dev>
In-Reply-To: <481526@nixpkgs.nixlore.dev>
References: <481526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481526#issuecomment-3770989525
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> who owns the socket? what are the permissions of the socket? what happens when someone specified socket location, owner, and permissions in the fpm configuration

Default ownership and permissions from systemd were root:root 0666, but I have updated the code so that the settings from php-fpm will set the relevant directives in the socket unit. The new defaults would be the pool owner/group and mode 0660. Additional options such as the firewall and backlog is now also being set in this way.

> acls?

ACLs are seemingly a shortcoming. I can't seem to find any issues or mentions about it in the systemd tracker either.

It could be possible to run `setfacl` in `socketConfig.ExecStartPost`. What do you think about it?

EDIT: on second thought, I suppose this solution would leave a small gap of time where the ACL is not enforced. I guess it could still be done if the initial mode is set so it's inaccessible to everyone until the ACL has been set or something. Maybe too convoluted to be worth it, idk.

> does this handle both path and ip based sockets?

Yes

> did you do any research into upstream php specifically suggesting not using this feature in production and the ramifications of doing so, then document them in the module?

Not extensively, apart from looking at the documentation. There isn't a lot about it out there as far as I can find. Most of the links are more focused on the how, rather than why. There is an RFC from 2012 that lists some objections here, but it's possibly a bit biased towards merits: https://wiki.php.net/rfc/socketactivation.

> is there an easy escape hatch if someone doesn't want to/can't use this?

Not easily accessible, but I think you could forcefully override the `FPM_SOCKETS` envvar in the unit, and disable the socket unit.
