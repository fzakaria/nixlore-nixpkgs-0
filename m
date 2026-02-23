From: "davidkern" <davidkern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tracy: 0.11.1 -> {0.11.1, 0.12.2, 0.13.1}
Date: Mon, 23 Feb 2026 19:54:32 +0000
Message-ID: <476455.c3946975227@nixpkgs.nixlore.dev>
In-Reply-To: <476455@nixpkgs.nixlore.dev>
References: <476455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476455#issuecomment-3946975227
X-GitHub-Login: davidkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think a safe policy for keeping older versions of tracy, but not keeping everything would be to only package the last 3 major releases and dropping the oldest ones as new major versions are released, with the newest version of tracy being the default when just invoking `tracy`.
>
> What do you think @davidkern and @nagisa?

That tracks with my thinking. Personally I do have a project that I do not control that still uses 0.11.1, but also one that I can keep up to date. The issue comes in that tracy often gets pulled in as a dependency by another library, locking to a particular version, that can't be changed without changing the version of the framework being used. Changing a framework like that for a game in development is a major decision, so providing some runway to support a few versions is important.

I think the three we support currently is the right mix (all three are active releases upstream, none have been pulled). We wouldn't keep point releases around, just the latest of each major version since that is what pins the protocol version.

The only addition to the policy I'd make is "unless it is too difficult to keep one" - we don't want to cause any extra work for nixpkgs as a whole. If a big change would break older tracy packages and fixing them would involve a lot of effort, we would just drop them rather than be a blocker.

I can codify this in the README.md when I fix the typo. Thanks for raising the question, I think this was partly discussed in passing while creating this PR, but it will be better to document it explicitly.
