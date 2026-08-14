From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] SDL_audiolib: fmt -> fmt_11, unbreak
Date: Fri, 14 Aug 2026 07:31:50 +0000
Message-ID: <552375.r4934979967@nixpkgs.nixlore.dev>
In-Reply-To: <552375@nixpkgs.nixlore.dev>
References: <552375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552375#pullrequestreview-4934979967
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The only consumer is `devilutionx`, which likely needs the same pin to `fmt_11` or we get symbol collision / similar build errors: https://github.com/NixOS/nixpkgs/blob/0e251e24a4f24e036a084b6b4b2d2491af4167f4/pkgs/by-name/de/devilutionx/package.nix#L16

However, even pinning that to `fmt_11` it still explodes, and i am confused.

In general i somewhat disagree with pins and would just drop the stuff unless there is provably a user. Particularly, `devilutionx` is broken with noone complaining in issues, meaning `SDL_audiolib` is practically an unused library.

That said, this *does* fix `SDL_audiolib`, so eh. You cared enough to do the PR, so we may as well merge it and drop it some other time.
