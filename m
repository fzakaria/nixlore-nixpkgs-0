From: "BerriJ" <BerriJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixosTests.firewall-nftables: fix race condition
Date: Mon, 31 Aug 2026 07:48:45 +0000
Message-ID: <558149.c5475369999@nixpkgs.nixlore.dev>
In-Reply-To: <558149@nixpkgs.nixlore.dev>
References: <558149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558149#issuecomment-5475369999
X-GitHub-Login: BerriJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ran the VM test twice on x86_64-linux with this commit cherry-picked onto current `master` (this PR targets `staging-nixos`, which isn't in the binary cache — building from the PR head starts compiling unrelated packages from source). Both runs green: 139s and 133s.
> 
> One observation that may support the change: in the run log, the `switch-to-configuration test` step takes **30.5 seconds**. With `grep -qF`, grep exits at the first match and closes the pipe, so `switch-to-configuration` can take SIGPIPE partway through that window — and since the shell only reports the last command's status, the step still "succeeds" while its work is truncated. Dropping `-q` makes grep drain the whole stream. If that's the mechanism you found, it would be worth a line in the commit message; it's not obvious from the diff alone.
> 
> I did not manage to reproduce the original failure, so this confirms the fixed test is stable, not that the unfixed one was flaky.

Thank you for testing and for your suggestion. I have added a small comment to the commit message which explains it.
