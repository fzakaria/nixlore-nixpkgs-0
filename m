From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymupdf: disable tests that fail on Darwin, adopt
Date: Sat, 29 Nov 2025 00:30:15 +0000
Message-ID: <466035.c3590745231@nixpkgs.nixlore.dev>
In-Reply-To: <466035@nixpkgs.nixlore.dev>
References: <466035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466035#issuecomment-3590745231
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @sarahec I wasn't implying anything about your paygrade. I can also understand that the no GUI decision was made in an era with 30-50 times less memory/dollar available.
> 
> I doubt many GUI tests would change the output hash.
> 
> Also, I suppose an alternative setup is that there is the mere "building" of package and an additional CI step which would run UI tests based on those in the actual source code. So, those "disabled" tests (at least those requiring some special resource like a GUI, but its generalization would be a network call) would still actually run in CI. Pretty sure that a lot of modules already have VM tests.
> 
> And, yes, I can understand that you just want this thing to work, and presumably want to get on with your life.

Forgive me if I'm wrong, but you seem to be new to nixpkgs and our conventions. If so, I encourage you to submit some PRs as that's the quickest way to learn how we review.

re: GUIs and VM tests, GUI tests would yield the same output hash but potentially inconsistent test outcomes. (This happens frequently in plotting packages, for example.)

re: VM tests, yes we have those -- they're called "passthru tests" and are generally integration tests.
