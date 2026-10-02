From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_[Backport_release-26.05]_ejabberd:_26.07_?= =?utf-8?q?=E2=86=92_26.09?=
Date: Fri, 02 Oct 2026 15:34:12 +0000
Message-ID: <569414.c5955764093@nixpkgs.nixlore.dev>
In-Reply-To: <569414@nixpkgs.nixlore.dev>
References: <569414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569414#issuecomment-5955764093
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I merged the master PR because it was good enough and is a security fix. In general it's best to do another build on the backport because it can be quite different over time. If the build is failing, hydra will fail, meaning users will attempt to build themselves when they go to upgrade and it'll fail for them. Both blocking their ability to upgrade, and forcing them through an unnecessary build step.

For a package like ejabberd I'd be surprised if you need much in the way of resources to build it. Even if you can't build the whole test suite, ensuring the main package itself builds is useful.
