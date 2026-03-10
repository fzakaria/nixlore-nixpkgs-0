From: "giorgiga" <giorgiga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.radicle: Update documentation
Date: Tue, 10 Mar 2026 16:21:13 +0000
Message-ID: <498543.c4032743629@nixpkgs.nixlore.dev>
In-Reply-To: <498543@nixpkgs.nixlore.dev>
References: <498543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498543#issuecomment-4032743629
X-GitHub-Login: giorgiga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do not understand your script's need to fetch it from `config`. 

Yeah... I wasn't super-clear about my use case, sorry: I'm using `rad-system` in a systemd service, and I had to put it in the unit's PATH.

Yeah, I could just have added `/run/current-system/sw/bin/rad-system`, but... that felt too dirty (in this specific case it would have actually been mostly, since the script only makes sense if the radicle service is enabled).

> I would just mention `rad-system` in the description of `services.radicle.enable`, `rad-system` is a workaround that we should be able to remove with `systemd` v258's `systemd-analyze unit-shell`.

Definitely! It didn't occur to me that `rad-system` could be a temporary thing.

I'll update and force-push; it's gonna take a while, since I want to try out all your suggestions (BTW: thanks!). It's not like there's any hurry anyway :)

If you have time, let me know if you think the "other things that I feel might be worth doing" are indeed worth doing.

To be honest, the more I look into radicle, the more things look like early alpha stage (not the protocol, of course)... I'm starting to think it's not worth doing anything until things stabilize (on the other hand, given the state of radicle's documentation in general, any extra bit of documentation may be valuable).

I'll mark this PR as a draft for now and come back to in a few days (probably in the coming weekend, hopefully before that).
