From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] forgejo-lts: 11.0.12 -> 15.0.0, forgejo: 14.0.4 -> 15.0.0
Date: Thu, 16 Apr 2026 22:27:46 +0000
Message-ID: <510639.r4124811636@nixpkgs.nixlore.dev>
In-Reply-To: <510639@nixpkgs.nixlore.dev>
References: <510639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510639#pullrequestreview-4124811636
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Overall fine with me now, thanks.

Just note that we won't be able to cherry-pick the `forgejo: 14.0.4 -> 15.0.0` to `release-25.11` without also pulling in bits of `forgejo-lts: 11.0.12 -> 15.0.0` because of #509995.

And because of the `lts = true`, we would make `forgejo.tests` meaningless on `release-25.11`  (as that would point to `nixosTests.forgejo-lts`, without `forgejo-lts` being aliased to `forgejo`). 

Considering that we have to backport this manually either way, this is probably fine.
Just something to watch out for whoever ends up doing the backport.

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
