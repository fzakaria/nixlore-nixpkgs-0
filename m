From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-container: use `machinectl shell` and `systemd-run`
Date: Sun, 03 May 2026 02:03:28 +0000
Message-ID: <499574.c4365173401@nixpkgs.nixlore.dev>
In-Reply-To: <499574@nixpkgs.nixlore.dev>
References: <499574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499574#issuecomment-4365173401
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Given that nixops is pretty dead, I'd say if it's only nixops, we shouldn't bother anymore.
> 
> I'm not using this subsystem anywhere anymore, so I have no reason to test.

Got it. I checked, and it seems like Nixops 2.x doesn't even have the container backend anymore? So I agree that we shouldn't be bothering to try and fix problems around the 1.x backends.

> It might be worth checking if a declarative NixOS container survives a nixpkgs update with a systemd update being applied with a switch.

For a quick one-off test I tasked an LLM to whip up a NixOS VM test to ensure that these new command implementations survive both a systemd daemon re-exec on the host, and on the container side. So far, I've only tested `nixos-container run` (`systemd-run --wait` based), but both host-side and container-side systemd reexecs seem to work. I've looked at the test and output and have convinced myself that it's correct---if such a test is something we're interested in having upstream, I'm happy to re-write the test from hand myself.

@Ma27 transitioning this back into a full PR. It seems like this is better than the status quo.
