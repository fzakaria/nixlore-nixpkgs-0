From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switch-to-configuration-ng: use EnqueueUnitJobMany() for units
Date: Thu, 12 Nov 2026 14:18:40 +0000
Message-ID: <586729.c6826107288@nixpkgs.nixlore.dev>
In-Reply-To: <586729@nixpkgs.nixlore.dev>
References: <586729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586729#issuecomment-6826107288
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes I definitely think that this will be an improvement over what we have right now!

For the ordering cycles, AFAICT you'd get a `TransactionOrderIsCyclic` error back from the dbus call, but I didn't actually try it out. In that case we can match that and then just bail with a clear error for the user. I don't think that there is a good way to deal with this besides the user fixing their config.

For the last point, AFAIK, the transactions are never merged together, but once a transaction is submitted, all its jobs go into one single job queue, together with those of any other transactions that got submitted, and before a job is picked off of the queue there is still a check for runnability (which checks ordering against other jobs in the queue). This is probably why your orderings would sometimes fix issues (but it's racy, it only works when the job that should start later, hasn't been started yet when the other job is being enqueued).
When a new transaction would cause a cycle that can't be broken (because none of the jobs in the cycle can be dropped) then it is refused with an error.

So before this change, an ordering cycle would mean that a single service is not started. The tx only has one top-level job, so it cannot have a cycle between the requested jobs, but it can have a cycle with edges from the job queue, in which case the tx with the single unit is aborted if the cycle cannot be broken by deleting a job.
This is inherently racy, since it depends on how fast the job queue is being drained.

With the new method, the transaction contains all units at once, and so a cycle between them can never be broken and all start jobs would be aborted, and we don't start anything at all. The nice thing here though is that this is no longer racy for cycles that don't involve jobs from the job queue.
