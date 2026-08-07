From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: use timedelta for timeouts and durations
Date: Fri, 07 Aug 2026 14:13:42 +0000
Message-ID: <542374.c5218146808@nixpkgs.nixlore.dev>
In-Reply-To: <542374@nixpkgs.nixlore.dev>
References: <542374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542374#issuecomment-5218146808
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and I think it would be weird if we allowed retry(..., timeout_seconds=dt.timedelta(minutes=10). Maybe we just have to live with the "new" argument names being kwargs only until we can fully remove the old argument names?

So even with changed argument order (which we need to not break a bunch of things), I'd prefer to have people be able to do `retry(fn, timedelta(...))`. Remembering that "argument 2 is the duration" is much easier than the exact name, especially since we've never been consistent and are not in this change (for good reasons, `timeout` or `duration` isn't an ideal name for each case we're facing in here). On top, the case you're describing is one that even gives a warning, so I'd argue that's fine?
