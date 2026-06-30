From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix too long TMPDIR detection
Date: Tue, 30 Jun 2026 21:03:22 +0000
Message-ID: <537167.c4847892395@nixpkgs.nixlore.dev>
In-Reply-To: <537167@nixpkgs.nixlore.dev>
References: <537167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537167#issuecomment-4847892395
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Happy to add tests, but it would help for you to share what test cases you have in mind. In my opinion, it would be sufficient to have a unit test that makes sure this function doesn't crash

I expect the unit tests to cover at least:
- The common cases: `TMPDIR=/tmp` and `TMPDIR=/var/tmp`
- The case that broke for you: `TMPDIR=/home/runner/work/_temp`

> and then a nixos integration test that makes sure we can actually deploy to a machine even when our tempdir is long.

NixOS integration tests doesn't work well here because each test is expensive. We have a test already covering one case but I don't expect everyone keep adding other cases and bloating our IT tests even more.
