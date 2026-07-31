From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meta.problems: move unsupported platform support to meta.problems
Date: Fri, 31 Jul 2026 13:08:20 +0000
Message-ID: <545234.c5143194691@nixpkgs.nixlore.dev>
In-Reply-To: <545234@nixpkgs.nixlore.dev>
References: <545234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545234#issuecomment-5143194691
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

did some initial measurments on thunk counts. It seems like for firefox this currently requires ~0.3% more thunk generation:
https://github.com/user-attachments/assets/77a06f30-235b-48cb-8239-578e721b1936

I've played with some line-level thunk profiling counters and here are the current results:

https://s.rammhold.de/nix-thunk-profile-baseline/
https://s.rammhold.de/nix-thunk-profile-new/

This currently tanks the Nix eval wallclock performance but should give reasonable numbers. Needs more testing tho.. Very first draft.
