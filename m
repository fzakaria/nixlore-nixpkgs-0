From: "nwf" <nwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] coreutils: 9.9 -> 9.10
Date: Mon, 23 Feb 2026 19:32:00 +0000
Message-ID: <487081.c3946870288@nixpkgs.nixlore.dev>
In-Reply-To: <487081@nixpkgs.nixlore.dev>
References: <487081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487081#issuecomment-3946870288
X-GitHub-Login: nwf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I trip over this on my very-many-core powerpc64le machine.  It does not appear to be an OOM for me, but it's definitely possible that a timeout trips with the system under load?

`Hangup` is a bit strange and probably indicative of something, too: it (usually) means that the process's controlling terminal has gone away... are coreutils tests run in some unusual way with a new pty or something of that ilk?

ETA: as a workaround, I have patched the `coreutils` package with `enableParallelChecking = false;` and that seems to solve the problem, but is far from ideal.
