From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/test: init
Date: Thu, 21 Aug 2025 19:29:14 +0000
Message-ID: <435547.c3211825861@nixpkgs.nixlore.dev>
In-Reply-To: <435547@nixpkgs.nixlore.dev>
References: <435547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435547#issuecomment-3211825861
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just thought. Another way we could handle that would be to make the job name dynamic.
> 
> E.g. it is named `no PR failures` for `pull_request_target` and `merge_group` events, but we name it something else like `no PR failures (test)` for `pull_request` events.

That's exactly my thought on how to handle this additionally. I find `no PR failures (test)` too dangerous because of "partial matches" - do we know how GitHub behaves there exactly? Thus my idea was to go with `no Test failures` and `no PR failures` - aka interpolating the wrapper workflow's name in there.
