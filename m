From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/42] various: fix builds and unbreak on darwin
Date: Tue, 03 Nov 2026 11:23:51 +0000
Message-ID: <581583.c6602530377@nixpkgs.nixlore.dev>
In-Reply-To: <581583@nixpkgs.nixlore.dev>
References: <581583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581583#issuecomment-6602530377
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is a larger discussion to be had about whether we want to encode lingering intent or context when setting `meta.broken`. This could maybe be addressed now that `meta.problems` is slowly taking shape.

True. Right now, we can only infer why meta.broken was set based on the comments and its Hydra status. If it never built on darwin and is marked broken, it probably isn't supported (or requires specific darwin packaging changes).

If it used to build correctly and now fails, the error usually gives a clue, but it's a mixed bag. Unfortunately, many packages don't limit platforms: they are reviewed solely on x86_64-linux, go straight into Hydra, and end up failing from day one.

> "broken, has no darwin maintainer"

This does happen frequently, although badPlatforms seems to be a better fit, for example here:
- https://github.com/NixOS/nixpkgs/pull/566202


@thetayloredman I apologize for the slightly off-topic discussion we started here. :)
