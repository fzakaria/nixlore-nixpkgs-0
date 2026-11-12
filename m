From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: use EnqueueUnitJobMany() for units
Date: Thu, 12 Nov 2026 12:28:38 +0000
Message-ID: <586729.r5874457295@nixpkgs.nixlore.dev>
In-Reply-To: <586729@nixpkgs.nixlore.dev>
References: <586729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586729#pullrequestreview-5874457295
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

So I think there are a couple of issues we need to handle here:

1. this will not work when switching from a running systemd older than 262. We only re-exec the daemon after we run the stop jobs, and so on systemd < 262 we will get `UnknownMethod` when we try to stop units, which this PR doesn't handle. I think we need to either refuse a switch from < 262, or detect the error and still do the individual enqueues for the stop jobs in that case. We can then delete that fallback code in a release or two.
2. we also need to handle user units the same way
3. any error while building the transaction, will abort the whole transaction. I think we should check some things up front, like that a unit was loaded correctly and that it actually supports the action that we are about to take on it. Any units that fail the test, are then dropped from the transaction. I think these are just some simple dbus calls (`ListUnitsByNames` for load and active state, `CanStart`/`CanStop`/`CanReload` for the actions) and it would make it less likely that the whole transaction is aborted because of a malformed unit file.
4. we can now run into ordering cycles, which we couldn't have before because each unit ran in its own transaction. I think we probably just want to match on that error, print a clear error message, and abort.

One other risky thing here, is that if the start transaction aborts, we leave the system with potentially a bunch of units stopped, whereas before most of them would still have been restarted in their own transactions, so this might leave a system in a degraded state without a clear way to recover it (eg a headless system with no ssh). I wonder if we should somehow still try to restart the units that we stopped.
