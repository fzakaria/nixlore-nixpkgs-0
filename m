From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre-web: fix build by relaxing wand dependency
Date: Fri, 27 Mar 2026 03:55:42 +0000
Message-ID: <503253.c4139972006@nixpkgs.nixlore.dev>
In-Reply-To: <503253@nixpkgs.nixlore.dev>
References: <503253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503253#issuecomment-4139972006
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Have you tested with patching requirements.txt? The [changelog](https://docs.wand-py.org/en/0.7.0/changes.html) doesn't show any breaking changes and would be a much simpler fix.

I took a look and imagine this would work as well. Although, there are breaking changes, even if the API interface is the same. It seems odd to introduce a dependency that could break in the future and would be a real pain to debug.

An example of an issue that could happen, related to a change like was made in regards to https://github.com/emcconville/wand/issues/653.
1. calibre-web does not currently use liquid_rescale
2. we introduce 7.0+ that has a default value of `delta_x=1`
3. calibre-web continues to use <7.0, adds something with liquid_rescale and expects a default value of `delta_x=0`
4. calibre-web from nixpkgs uses `delta_x=1`, which results in a different usage results and it's unclear why

This is obviously a contrived example, and wouldn't be that bad, but this seems to set a precedent that a little sloppiness is OK, in order to avoid additional operational work. And the same approach could cause much more major issues elsewhere if this approach is used widely.

Ultimately, if that is the general policy, I'm fine with that. I'm just trying to be clear on what the potential issues are, so that I can make sure we are on the same page, and I can understand how to approach issues like these going forward.
