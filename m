From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost: fix cygwin build
Date: Sat, 20 Dec 2025 18:00:52 +0000
Message-ID: <472755.c3677999341@nixpkgs.nixlore.dev>
In-Reply-To: <472755@nixpkgs.nixlore.dev>
References: <472755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472755#issuecomment-3677999341
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can the patches have the same structure as the upstream PRs, rather than being one big patch?

So you mean like one patch per-commit in each submodule?  That's definitely possible, but I had to backport these fixes, and I also had to transform the patch to be applicable to the source release, which has a different structure to the super-project.

I did that with `git format-patch -1 --submodule=diff --stdout | sed 's:libs/.*/include/boost:boost:'`.

In order to fix the paths in the submodule patches I'd have to use something like `extraPrefix`, and then also do the include path transform as above afterwards, since the submodule patches would now apply outside the submodule path.

As an aside, I was playing around with buidling direct from the super project (https://github.com/NixOS/nixpkgs/compare/master...corngood:nixpkgs:boost), and thinking about doing the 190 update, maybe writing an update script, etc.  I'm just not sure if I'm ready for another new project right now.
