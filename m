From: "ARitz-Cracker" <ARitz-Cracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: disable tests for now
Date: Tue, 03 Nov 2026 16:43:23 +0000
Message-ID: <582069.c6609900646@nixpkgs.nixlore.dev>
In-Reply-To: <582069@nixpkgs.nixlore.dev>
References: <582069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582069#issuecomment-6609900646
X-GitHub-Login: ARitz-Cracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just to make sure, this isn't fixed in 2026f, right?
> 
> or rather: was this broken by 2026f?

2026e and 2026f are both broken if tested on or after 2026-11-01, due to recent changes in DST policy in Canada. This is because some tests depend on the "current time", or the value of the `CHECK_NOW_TIMESTAMP`. Which means, the tests are non-deterministic unless the `CHECK_NOW_TIMESTAMP` environment variable is set, which upstream suggests should be set to the time of release somehow.
