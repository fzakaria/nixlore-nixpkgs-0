From: "kubukoz" <kubukoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fakecloud: init at 0.13.3, buildGithubBinary: init
Date: Fri, 08 May 2026 15:19:53 +0000
Message-ID: <517036.c4407568920@nixpkgs.nixlore.dev>
In-Reply-To: <517036@nixpkgs.nixlore.dev>
References: <517036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517036#issuecomment-4407568920
X-GitHub-Login: kubukoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to give the rest proper attention and time, but I also wanted to comment on this part already:

> While meta.sourceProvenance is set correctly, we generally want to incentivize building from source in nixpkgs for supply chain security. This builder does push us away from that direction.

I agree, building from source is great. But I think there are legit reasons to stray from it here - I'll cite two:

1. In the case of fakecloud, it's a really long build  - took about half an hour to build on my machine (MBP with M1 Max), I don't know how powerful Hydra is but I'd rather avoid hogging the runners if this turns out to require too much compute power. And the project is very actively developed, so rebuilds will happen relatively often.

2. Scala apps - the binary release distribution model is very common to Scala applications - scala-cli, coursier, scalafmt, sn-bindgen, cellar - for example. Building Scala in Nix is an unsolved mystery (there's a history there, I can expand if needed), and wrapping the binaries is realistically our best bet at this time.

---

I understand not wanting to make this type of utility very commonly used, but at the same time I don't want to repeat the same updater pattern in each of those packages (I was planning to contribute derivations for the missing ones, right after this PR).

On one hand, the builder might not be necessary - the updater is where it's at. But then again, the updater relies on a certain structure of `sources.json` which the builder could help with...
