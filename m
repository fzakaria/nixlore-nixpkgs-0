From: "henrirosten" <henrirosten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dfdiskcache: relax pandas<3 upper bound
Date: Tue, 21 Jul 2026 13:17:28 +0000
Message-ID: <540439.c5034529504@nixpkgs.nixlore.dev>
In-Reply-To: <540439@nixpkgs.nixlore.dev>
References: <540439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540439#issuecomment-5034529504
X-GitHub-Login: henrirosten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @fredclausen, verified locally on x86_64-linux:

- `python3Packages.dfdiskcache` builds with this change and the upstream test suite passes against pandas 3.0.4 / python 3.14.6 (4 passed, nothing skipped). The tests cover set/get roundtrips, TTL expiration, touch, prune and delete with real DataFrames, so pandas compatibility is actually tested here.
- sbomnix currently fails to build on master because of this pin. With the changes from this PR applied, it builds again and the resulting binary works. So this PR fixes the sbomnix build too.

Upstream still pins pandas<3 as of v0.1.0, so relaxing the constraint makes sense even if the package gets bumped later.
