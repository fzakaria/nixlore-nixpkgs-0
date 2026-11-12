From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: use EnqueueUnitJobMany() for units
Date: Thu, 12 Nov 2026 13:38:32 +0000
Message-ID: <586729.c6825157439@nixpkgs.nixlore.dev>
In-Reply-To: <586729@nixpkgs.nixlore.dev>
References: <586729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586729#issuecomment-6825157439
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for your feedback!
Just to be sure we're on the same page, you're OK with the general direction this PR is going, provided that the soundness issues you pointed out are being fixed?

> this will not work when switching from a running systemd older than 262. We only re-exec the daemon after we run the stop jobs, and so on systemd < 262 we will get UnknownMethod when we try to stop units, which this PR doesn't handle. I think we need to either refuse a switch from < 262, or detect the error and still do the individual enqueues for the stop jobs in that case. We can then delete that fallback code in a release or two.

I think we want to handle this since you'd always run the stc-ng from the new generation, i.e. not even `switch-to-configuration boot` would work unless we're OK with waiting a few months with this.

On that note, how do the systemd maintainers feel about tests that contain an upgrade from systemd N-1 to N?

> [point 2 & 3]

ack :+1:

> we can now run into ordering cycles, which we couldn't have before because each unit ran in its own transaction. I think we probably just want to match on that error, print a clear error message, and abort.

will see what the dbus api lets us do here.

> One other risky thing here, is that if the start transaction aborts, we leave the system with potentially a bunch of units stopped, whereas before most of them would still have been restarted in their own transactions, so this might leave a system in a degraded state without a clear way to recover it (eg a headless system with no ssh). I wonder if we should somehow still try to restart the units that we stopped.

As far as I understood systemd's behavior, using the non-many variant in DBus meant that things *might* end up in a single transaction, but it's not guaranteed. That'd match my observation that I could fix some ordering issues on switch by applying After= to the right spots, but we still ran into these issues after e.g. updating to a newer nixos-unstable with a staging cycle merged in causing a restart of ~everything. So I agree, but I'm not sure if this is really a new problem.
