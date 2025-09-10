From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.makeOverridable: propagate .override
Date: Wed, 10 Sep 2025 19:16:41 +0000
Message-ID: <441853.c3276216072@nixpkgs.nixlore.dev>
In-Reply-To: <441853@nixpkgs.nixlore.dev>
References: <441853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441853#issuecomment-3276216072
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not sure I have a super clear opinion on whether this is a good thing or not. I dislike `.override` in general for mixing defined public API (feature flags, dependencies explicitly intended to be overridden) and `.overrideAttrs`‐style monkey‐patching. So my initial reaction is a negative “this is exposing even more implementation details of packages”, but… we’re already pretty deep down that hole already.

The thing is.. that `.overrideAttrs` already works in these cases. So right now, in these scenarios, `overrideAttrs` just works - while `override` doesn't. In light of #421201, we should make `.override` better than it is right now.

I do dislike the confusion of flags and dependencies as well - and with `overrideAttrs` discouraged, it will only become more, because now a lot of packages will need to expose things like `src`, `version`, `hash` or something like that. I do think that's a different problem to solve, though.
