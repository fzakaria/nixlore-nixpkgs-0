From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fakecloud: init at 0.13.3, buildGithubBinary: init
Date: Mon, 11 May 2026 14:47:02 +0000
Message-ID: <517036.c4421780634@nixpkgs.nixlore.dev>
In-Reply-To: <517036@nixpkgs.nixlore.dev>
References: <517036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517036#issuecomment-4421780634
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1. In the case of fakecloud, it's a really long build  - took about half an hour to build on my machine (MBP with M1 Max), I don't know how powerful Hydra is but I'd rather avoid hogging the runners if this turns out to require too much compute power. And the project is very actively developed, so rebuilds will happen relatively often.

That's absolutely nothing for Hydra.

---

I would prefer that the buildGithubBinary builder function not be added.  For one thing, builder functions are in general problematic due to not affording composition.  Arguably that's not a big deal in this case.  But I also think it adds additional friction to porting packages to build from source, to facilitate something we'd rather avoid (packaging pre-built binaries).
