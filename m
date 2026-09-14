From: "JakeHillion" <JakeHillion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-librespot: 0.9.0 -> 0.10.3
Date: Mon, 14 Sep 2026 23:18:17 +0000
Message-ID: <548552.c5672116685@nixpkgs.nixlore.dev>
In-Reply-To: <548552@nixpkgs.nixlore.dev>
References: <548552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548552#issuecomment-5672116685
X-GitHub-Login: JakeHillion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a little surprised this got held back, and I'm wondering what the best solution would be for future updates. For context, I use `go-librespot` without `music-assistant` - it's a perfectly usable binary in isolation, so has consumers that aren't in-tree.

I see that #547702 is merging a new `go-librespot` in parallel with the `music-assistant` update now, so that's good news and does unblock me. But even then, we're merging `0.9.0` which is the version specified in the Dockerfile, while 0.9.1 has already been out for a week.

It seems that `music-assistant` isn't particularly quick at updating their dependency on `go-librespot`, and also ends up with really substantial updates that need a lot of testing because of all its dependencies. Would it be worth potentially adding a second version of this package for `music-assistant`'s consumption, or having `music-assistant` override the version internally? I don't otherwise see a path to getting timely updates for `go-librespot`.
