From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiohttp: drop superfluous test dependency
Date: Thu, 28 Aug 2025 19:39:01 +0000
Message-ID: <438003.r3166259547@nixpkgs.nixlore.dev>
In-Reply-To: <438003@nixpkgs.nixlore.dev>
References: <438003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438003#pullrequestreview-3166259547
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

master: `============ 4205 passed, 23 skipped, 8 xfailed in 62.65s (0:01:02) ============`
this PR: `============ 4205 passed, 24 skipped, 6 xfailed in 67.08s (0:01:07) ============`
The same number of tests passes, but an extra one gets skipped (instead of xfail). The xfails being skipped now are the `autobahn` tests:

```
SKIPPED [1] tests/autobahn/test_autobahn.py:13: could not import 'python_on_whales': No module named 'python_on_whales'
```

That said: seeing as those tests were in xfail anyways, we might as well not run them.

Reviewed-by: GrimmTheShrimp <GrimmTheShrimp@users.noreply.github.com>
