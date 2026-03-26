From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: avoid crashing when fds are closed by using `log::`
Date: Thu, 26 Mar 2026 10:57:09 +0000
Message-ID: <503032.c4133620428@nixpkgs.nixlore.dev>
In-Reply-To: <503032@nixpkgs.nixlore.dev>
References: <503032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503032#issuecomment-4133620428
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Main issue is that this now broke because s-t-c is outputting logs on stdout, while nixos-rebuild is supposed to only return the new store path on stdout, so this breaks for instance the nixos-upgrade service in nixpkgs (and likely other tools).

I didn't realize that. Are you aware of any tests exercising that expectation?

Good point that this might also mean it'd be good if we sent the spawned processes' stdout to our stderr. However, AFAICT that'd be a change in behavior, so we'd need to make sure there isn't _other_ tools that actually assume stdout to hold the output of those processes, right?

> I think s-t-c should just never write to stdout.

This was due to me mixing up the meaning of `<=` on loglevels, that should now be fixed.

> I included some other small improvements and suggestions as well.

Great stuff, thanks, will make some more improvements based on these later.
