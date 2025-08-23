From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/prepare: identify real base branch
Date: Sat, 23 Aug 2025 10:36:28 +0000
Message-ID: <435596.c3216689565@nixpkgs.nixlore.dev>
In-Reply-To: <435596@nixpkgs.nixlore.dev>
References: <435596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435596#issuecomment-3216689565
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added an `if (headClassification.type.includes('wip'))` - only if that's the case, we will do all the "best merge-base" checks. If the head ref is a development branch, then we're merging between these branches and can't sensibly make such a check. Also, it's not required, because these can't be force pushed to anyway, so there is no way to change anything about it.
