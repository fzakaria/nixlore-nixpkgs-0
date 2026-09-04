From: "trungfinity" <trungfinity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] borgbackup: 1.4.4 -> 1.4.5
Date: Fri, 04 Sep 2026 17:21:14 +0000
Message-ID: <558692.c5544090348@nixpkgs.nixlore.dev>
In-Reply-To: <558692@nixpkgs.nixlore.dev>
References: <558692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558692#issuecomment-5544090348
X-GitHub-Login: trungfinity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are the same two emborg failures the master bump hit: #543360 produced the identical `test_emborg_api` assertion (`tests/configs/subdir` missing from `paths`) plus the same four `test_emborg_with_configs` cases. Your read there was that emborg's tests are simply too strict, and it merged rather than waiting on the maintainer; #546780 landed two days later with the same failures, explicitly treated as non-blocking. emborg has been failing on master since.

I don't want to wave away the difference, though: emborg does build on `release-26.05` today, so this backport would break it there. That's a fair reading of "regression" in a way it wasn't on master.

My argument is just that the break is the known over-strict assertion rather than a functional problem in borg or emborg, and on the other side is CVE-2026-62268 in `borg extract` — the kind of fix a stable branch exists to carry.

Either route works for me: land the bump and let emborg match master, or I add a `disabledTests` entry for the over-strict assertion to this PR so nothing regresses on the branch. Happy to do the latter if you'd rather stable stay green.
