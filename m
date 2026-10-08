From: "cpu" <cpu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hickory-dns: v0.26.3 failing to build due to unit tests failing
Date: Thu, 08 Oct 2026 21:50:43 +0000
Message-ID: <571884.c6069725988@nixpkgs.nixlore.dev>
In-Reply-To: <571884@nixpkgs.nixlore.dev>
References: <571884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/571884#issuecomment-6069725988
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for flagging.

> Currently, I'm not sure whether those three unit tests need to be added to the list of the skipped unit tests, or whether they should be retained as active unit tests and there is a deeper issue behind their failure

I believe these are tests failing because the upstream's static test certificates expired. That was fixed on hickory-dns `main` with https://github.com/hickory-dns/hickory-dns/pull/3997

In https://github.com/NixOS/nixpkgs/pull/571622 a `preCheck` hack was added to regen. the stale certificates that should fix the issue for now. I think backporting a similar fix to the stable channel is probably the right move?
