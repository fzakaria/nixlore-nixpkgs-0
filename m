From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: 9.9 -> 9.10
Date: Tue, 24 Feb 2026 04:41:09 +0000
Message-ID: <487081.c3948954380@nixpkgs.nixlore.dev>
In-Reply-To: <487081@nixpkgs.nixlore.dev>
References: <487081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487081#issuecomment-3948954380
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @nwf is this repeatable for you.

Yes.

> I thought the "hangup" was from the environment being killed/restarted.

Sort of?  `make` [is reporting](https://github.com/mirror/make/blob/c63a5bc6a2881d515bb3020ed477fcba08fb2f3d/src/job.c#L573-L579) that children processes are dying of an uncaught `SIGHUP`.

> Can someone summarize what's happening please. Is the test-suite hanging?

No, this is not a hang; the test suite simply fails to run to successful completion.  That is, it dies of its own volition, without user or external intervention.

> How reproducible is this?

For me, trivially... unless I run the checks single-threaded (passes) or under `strace` supervision (in which case, it fails, but differently).  Go figure.

> p.s. Note we don't build kill(1) by default in version 9.10, so perhaps the testsuite is invoking a system kill in an unsupported way?

Possibly, but that seems unlikely.

Looking at the `.log` files left behind by the test suite (having passed `--keep-failed` to `nix-build`) reveals that I, too, am seeing a `fork: cannot allocate memory` report, but it's being swallowed by the logging infrastructure.

This is odd, since the system isn't under any particular memory pressure... it's got dozens of GB free despite everything else going on on it.  `man fork` also says that `ENOMEM` can come from "An attempt was made to create a child process in a PID namespace whose "init" process has terminated." which is at least somewhat consistent with the hypothesis that a pty's owning process is dying...

I'm afraid I have no more insight than that as of yet.
