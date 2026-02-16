From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] meta.problems: Custom package problems [RFC127]
Date: Mon, 16 Feb 2026 21:46:37 +0000
Message-ID: <478539.rc2814134519@nixpkgs.nixlore.dev>
In-Reply-To: <478539.rc2813977483@nixpkgs.nixlore.dev>
References: <478539@nixpkgs.nixlore.dev> <478539.rc2813977483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478539#discussion_r2814134519
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md

For those cases I actually think a simple `foo.attrThatMightNotExist or (throw "This does not work!")` would be best, because `meta.problems` will inherently allow users to ignore the problem and try anyways, which doesn't make a lot of sense if we know exactly where during evaluation it will fail.

So I think of `meta.problems` as a way for package maintainers to say that

> I'm warning you that there's a problem, but if you wanna see for yourself or think it's not a problem for you, feel free to ignore this, in which case you're on your own and can't complain if you run into the problem you ignored
