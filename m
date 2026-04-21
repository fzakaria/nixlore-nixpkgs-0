From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "nixos-test-driver: use info/error/debug log feature more"
Date: Tue, 21 Apr 2026 14:14:33 +0000
Message-ID: <511866.c4289231648@nixpkgs.nixlore.dev>
In-Reply-To: <511866@nixpkgs.nixlore.dev>
References: <511866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511866#issuecomment-4289231648
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My impression is that (this also relates to the discussion in https://github.com/NixOS/nixpkgs/pull/509655) there are 2 perspectives:

- (A) the person who writes and runs this test for their software regularly.
  - most of the time does not want to see test driver internals. not a systmed or whatever maintainer, can mostly trust that the driver itself works. or if it doesn't work, that would be very rare.
  - does not maintain any nixos infrastructure/staging branches, whatever
  - wants to save tokens on LLMs, wants clean output of *their* software
- (B) nixpkgs maintainer
  - maintains core tech stacks like systemd, qemu things, in/for the nixpkgs infrastrucutre staging branches etc.
  - is the first person to see it /get notified if something in hydra goes wrong
  - what's comfortable for (A) is annoying for (B): squelched output must be re-enabled to find out what's wrong in a hydra job. that's additional steps and annoying.

It seems like the needs of (B) block nice-to-have UX-improving things for (A).

@ma27 What do you think about the idea to say we add some kind of env var or easy override that runs teh loggers in verbose mode and that would be used across `nixosTests` etc. in the nixpkgs project.
But normal users, especially outside nixpkgs, can loglevel/mute/allowlist whatever they like and we also use `debug(...)` a lot to make life nicer for them.
