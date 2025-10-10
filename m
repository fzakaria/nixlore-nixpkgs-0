From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bpftrace: 0.23.5 -> 0.24.1
Date: Fri, 10 Oct 2025 21:26:55 +0000
Message-ID: <450486.c3392348259@nixpkgs.nixlore.dev>
In-Reply-To: <450486@nixpkgs.nixlore.dev>
References: <450486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450486#issuecomment-3392348259
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A fix is already available for the regression I brought up in the issue; so I'll replace this PR with something that updates bpftrace to 0.24.1 + fix tomorrow morning or whenever the fix is merged

Done!

There was another change causing bpftrace to use up more fd (3 per tracepoint when it used to use 2 each), making the same test fail without raising rlimit_nofile -- I've bumped the limit in the test, but https://github.com/bpftrace/bpftrace/pull/4716 also works, so if this get merged before this I'll update the PR again, but given the package doesn't build right now I don't think we should wait
