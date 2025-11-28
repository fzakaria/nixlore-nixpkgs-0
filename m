From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fetchgit: take `postCheckout` to allow gathering revision and commit metadata without leaving `.git`
Date: Fri, 28 Nov 2025 14:35:36 +0000
Message-ID: <465497.c3589560504@nixpkgs.nixlore.dev>
In-Reply-To: <465497@nixpkgs.nixlore.dev>
References: <465497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465497#issuecomment-3589560504
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not worried about the non-determinism of `git describe` here: fundamentally we're always accessing something from a third party, so the cast-iron guarantee that things haven't changed unexpectedly is the FOD hash not changing.

It's on the user to make sure they use the tools in a way that isn't inherently fragile. Someone relying on a source package marked "development latest" would be a poor idea, as would relying on a Git repository where tags aren't fixed (as GitHub recommends with GitHub Actions, for example).

I'd expect using `git describe` to be a bad idea in some circumstances, and a good idea in others. As a key example, I use it in https://github.com/me-and/nix-git-ci, which is testing the Git source code itself, where (a) unexpected changes to the describe output wouldn't be a problem and (b) the Git source repository has clear policies that make that unlikely anyway.
