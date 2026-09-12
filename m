From: "trungfinity" <trungfinity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] borgbackup: 1.4.4 -> 1.4.5
Date: Sat, 12 Sep 2026 10:18:50 +0000
Message-ID: <558692.c5645283187@nixpkgs.nixlore.dev>
In-Reply-To: <558692@nixpkgs.nixlore.dev>
References: <558692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558692#issuecomment-5645283187
X-GitHub-Login: trungfinity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda went with the second route: pushed 34d4c1634, which adds a `disabledTests` entry to emborg for the five cases that fail against borg 1.4.5 (`test_emborg_api` and `test_emborg_with_configs[93..96]`). All five trip on the same assertion — `tests/configs/subdir` no longer appears in `borg list` output for an empty directory in >=1.4.5 — and I reproduced that outside Nix against upstream emborg v1.42's suite (all pass on 1.4.4, exactly these five fail on 1.4.5), so it's a borg behaviour change the tests assert on rather than a build problem. The commit carries a `Not-cherry-picked-because:` footer since there's no master commit to pick from — emborg is still failing there after #543360. With this, nothing regresses on release-26.05 and the CVE-2026-62268 fix can land.
