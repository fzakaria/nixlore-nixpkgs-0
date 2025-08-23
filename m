From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "Merge remote-tracking branch 'origin/master' into staging-next"
Date: Sat, 23 Aug 2025 14:30:51 +0000
Message-ID: <436200.c3217058251@nixpkgs.nixlore.dev>
In-Reply-To: <436200@nixpkgs.nixlore.dev>
References: <436200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436200#issuecomment-3217058251
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What happened, with commit hashes:

28cafe5795ca21bd902bba7ce83cd4909a26c7b7 (`the-bad-merge`) is the bad merge with two parents: staging-next 281c9189d4b015a8f0f405690463489d6bdd3f1b (`the-bad-merge^1`) and master 4f64160ae1cf296cd029a78a9d109066ca3e6aee (`the-bad-merge^2`)

106b1418bc30cbae35addcb643a883e22de9573b (`the-revert`) is the revert of `the-bad-merge` (`git revert -m1 the-bad-merge`)

d826eeab52ea152c9f204015d0e5aaa00442311b (`the-goof`) is the goofed remerge with two parents: staging-next 106b1418bc30cbae35addcb643a883e22de9573b (`the-goof^1`) and master 368310a64c46f2a1a63b2fb5031ff873466ff654 (`the-goof^2`)

Due to the git footgun, `the-revert` and `the-goof` discarded everything in `the-bad-merge^1...the-goof^2`
