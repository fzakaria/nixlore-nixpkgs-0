From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rsync: fix tests in Darwin sandbox
Date: Fri, 15 Aug 2025 02:45:29 +0000
Message-ID: <431202.r3122676229@nixpkgs.nixlore.dev>
In-Reply-To: <431202@nixpkgs.nixlore.dev>
References: <431202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431202#pullrequestreview-3122676229
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This looks cleaner than [my attempt](https://github.com/NixOS/nixpkgs/pull/422649). Thanks!

BTW, it should be possible to readd fakeroot to `checkInputs` (on line 56) after https://github.com/NixOS/nixpkgs/pull/427036. This should allow the `chown` and `device` tests to pass (they're skipped without it, IIRC). fakeroot also [needs to set `propagatedSandboxProfile`](https://github.com/al3xtjames/nixpkgs/commit/d38ec3f8146139ad9bf263d66edd65ddb7a2057f) allow System V IPC on Lix, since it's not allowed in the default sandbox profile.

Reviewed-by: al3xtjames <al3xtjames@users.noreply.github.com>
