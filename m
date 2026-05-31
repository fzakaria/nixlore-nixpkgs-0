From: "msgilligan" <msgilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jextract-21: remove
Date: Sun, 31 May 2026 17:15:05 +0000
Message-ID: <519958.c4587459613@nixpkgs.nixlore.dev>
In-Reply-To: <519958@nixpkgs.nixlore.dev>
References: <519958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519958#issuecomment-4587459613
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any reason not to use `warnAlias` like `jellyseerr` a few lines above?

Thanks for looking at this and thank for the suggestion. Now I know where those messages I see (on other packages) are coming from!

I can think of two reasons not to do it.

1. It is possible (although unlikely) that someone is actually using `jextract` to generate headers for every build  of their project and I recall there were breaking changes before FFM went final in JDK 22, so it might be better to make this transition more explicit.

2. I suspect the number of users of `jextract-21` is really low (I may have been the only one and I am no longer using it.) So why not just make it a hard failure so `jextract-21` can be entirely removed from aliases sooner?
