From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/crowdsec: refactor architecture
Date: Tue, 24 Mar 2026 11:25:46 +0000
Message-ID: <446307.c4117426378@nixpkgs.nixlore.dev>
In-Reply-To: <446307@nixpkgs.nixlore.dev>
References: <446307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446307#issuecomment-4117426378
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gaelj alright, so... I hope that this version is working now...

I'd like to share my thoughts by the way... so after fighting with the setup again, I've come to the following conclusion because
I really want to finish this PR as well.

If I remember correctly, someone wrote a message who wanted to save have all stateful files in `/var/lib` as expected (for backups or so).
While this sounds reasonable this becomes a non-trivial task with `crowdsec` because it also writes to some files in `/etc/crowdsec` but I
don't know which commands or external processes (like the firewall bouncer) are writing to which files and I don't want to deep-dive into the codebase
of the `crowdsec` ecosystem for obv. reasons.

So there are basically two things which we could do:
1. I just yoink the previous state (@gaelj's commit which just works fine for him) and clean up the stuff which were for experimenting but leaves the config in a mixture state between trying
   to move some files to `/var/lib` which should be in `/etc/crowdsec` (according to the setup scripts of `crowdsec`)... or
2. I'm going all in and setup `/etc/crowdsec` and `/var/lib/crowdsec` [like](https://github.com/crowdsecurity/crowdsec/blob/master/build/debian/rules) [them](https://github.com/crowdsecurity/crowdsec/blob/master/build/debian/postinst) which should work (I really hope so).
   This step could be started with `1.` to reduce the amount of work.

   This would also mean to reintroduce something like an activation script to create all directories and files
   because for whatever reason the `crowdsec` binary doesn't create its directories in `/var/lib/crowdsec` and `systemd.tmpfiles.settings` doesn't get called
   in a simply `nixos-rebuild test` (and `switch`?) so I don't see any other way than creating a bash script
   which creates the files (also with the correct permission and owner then).

So... what do you think? (Everyone else is also free to participate)

I hope I didn't forget any important things which are relevant for the decision on what the best approach would be now...
