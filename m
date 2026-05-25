From: "rhenning" <rhenning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/refind: Cannot change "default_selection" setting for refind
Date: Mon, 25 May 2026 16:45:05 +0000
Message-ID: <453812.c4535794993@nixpkgs.nixlore.dev>
In-Reply-To: <453812@nixpkgs.nixlore.dev>
References: <453812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/453812#issuecomment-4535794993
X-GitHub-Login: rhenning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

yeah, i'm struggling with this one a bit, too.

the logic and intent behind `default_selection` as one of either `2` or `3` in `refind-install.py` is evading me. rEFInd has [a number of "smart" values available for the `default_selection` option](https://www.rodsbooks.com/refind/configfile.html#adjusting), making this choice feel somewhat limiting.

perhaps i've misunderstood the use case(s) envisioned by the maintainers, though. ~~is the inbuilt assumption here that most machines with rEFInd are going to have macOS installed, so we want to skip over entry `1`, or am i way off-base?~~

~~my machine, for example, no longer has macOS on it, and rEFInd now seems to load the _second_-to-most-recent NixOS generation by default.~~

happy to help sort this out with a patch or research, if needed.

---

_update:_ not looking to lure anyone into a wild-goose chase here, particularly with all the 26.05 release activity going on. i've worked around my issue by switching to Limine instead of rEFInd for the time being, as I don't really have the need to multiboot right now, but that doesn't necessarily negate the OP's bug report.

also, it seems that the rEFInd setup in my machine's ESP may have contained some additional "clutter" due to an older, imperatively-configured copy from a previous multiboot configuration.
