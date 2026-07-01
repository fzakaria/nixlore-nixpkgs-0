From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix too long TMPDIR detection
Date: Wed, 01 Jul 2026 16:39:39 +0000
Message-ID: <537167.c4857798805@nixpkgs.nixlore.dev>
In-Reply-To: <537167@nixpkgs.nixlore.dev>
References: <537167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537167#issuecomment-4857798805
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm looking into unit tests today, @thiagokokada. You asked for this:

> I expect the unit tests to cover at least:
> 
> The common cases: `TMPDIR=/tmp` and `TMPDIR=/var/tmp`
> The case that broke for you: `TMPDIR=/home/runner/work/_temp`

Which I can do, but it's a little weird:

- `tempfile` [caches the discovered tempdir in `tempfile.tempdir`](https://github.com/python/cpython/blob/v3.14.6/Lib/tempfile.py#L296-L308), so I need to clear it out to actually test various tempdirs.
- Creating paths like `/home/runner/work/_temp` is requires root access and is impolite to developers running these tests outside of the build sandbox, so I don't think we should do that.

I added a few tests that I think are reasonable, and give us complete code coverage. WDYT?
