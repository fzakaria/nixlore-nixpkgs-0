From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/pinned: update
Date: Fri, 24 Oct 2025 10:43:52 +0000
Message-ID: <450451.c3442458959@nixpkgs.nixlore.dev>
In-Reply-To: <450451@nixpkgs.nixlore.dev>
References: <450451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450451#issuecomment-3442458959
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the problem is that we have some "packages" that show up without platform suffix. Aka the `diff-...` artifacts contain lists of `hello.x86_64-linux`, `hello.aarch64-linux` - and `release-checks`, without suffix. The no-suffix things are filtered out for the comparison, so everything shows as zero rebuilds. That's correct.

But the `report` job looks at the diff- artifacts directly and does not filter these out. The report job is wrong and will need fixing.
