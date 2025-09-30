From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcec: enable build on darwin platform
Date: Tue, 30 Sep 2025 14:04:11 +0000
Message-ID: <445550.c3352353903@nixpkgs.nixlore.dev>
In-Reply-To: <445550@nixpkgs.nixlore.dev>
References: <445550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445550#issuecomment-3352353903
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * Are the verification steps and tests supposed to work somehow using an aarch64-darwin system?

@edejong `nixpkgs-review` should only rebuild packages affected by this PR if you invoke it correctly, its README should tell you all you need to know.

> * Should I have based my branch on a different (eg more stable) nixpkgs branch to prevent spurious failures or are these failures something I should report/fix?

No, targetting `master` is proper procedure, unless there's over 500 rebuilds, then you should target staging instead. I think CONTRIBUTING.md mentions this?

> * How much of these steps are also verified by CI on GitHub?

ofBorg is part of the CI steps and will build all packages affected by a PR but in general it's in short supply, especially Darwin capacity so the more you can test locally, the better.

> * Should it be possible to cross-compile and run tests for the other architectures?

On aarch64-darwin it's possible to run builds for x86_64-darwin but we don't require you do this. 

> * Is there some documentation somewhere that I missed on this?

If you've read CONTRIBUTING.md, probably not.

> * Would it be worthwhile to add a simple sanity check for the cecclient binary, to see if running it outputs the expected version number without crashing for example?

I'm not sure about the policy around adding package tests that are not upstream tests.

If you have a couple contributions already or once you do, feel free to [apply to the Darwin-maintainers team](https://github.com/NixOS/nixpkgs/issues/323144).

@aanderse, I'd say ping darwin-maintainers next time. Core is really meant for things relating to stdenv, bootstrapping and such, the higher the signal to noise ratio, the better.
