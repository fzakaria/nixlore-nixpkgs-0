From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/anubis: add support for a dedicated RuntimeDirectory per instance
Date: Thu, 28 Aug 2025 19:19:16 +0000
Message-ID: <437667.r3166157813@nixpkgs.nixlore.dev>
In-Reply-To: <437667@nixpkgs.nixlore.dev>
References: <437667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437667#pullrequestreview-3166157813
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks lovely, thank you!

I think it's possible to make an assert/warning by checking for the current defaults, and migrate forcefully on some NixOS edition. This was what I've opted into doing when I was a maintainer of Grafana module.

> IIRC you hardcoded it and that's what I did too when setting up Anubis :D

Haha, I'm on this picture and I don't like it :P

> Idea 2. will allow users to leave `BIND` and `METRICS_BIND` to their default, that would be a great addition.

I'm not a big fan of `systemVersion`, because... Well, I've always updated it after each NixOS release after looking at the release notes, and apparently you're not supposed to do it! Apparently, everyone advises to never update it at all. lol. So it would just exclude people who are on the older `systemVersion` from receiving the improvement, and it would also not really tell them about this upgrade. So I'd prefer to throw a warning or an error.
