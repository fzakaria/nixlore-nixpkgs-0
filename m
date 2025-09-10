From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib.makeOverridable: propagate .override
Date: Wed, 10 Sep 2025 19:04:43 +0000
Message-ID: <441853.c3276182104@nixpkgs.nixlore.dev>
In-Reply-To: <441853@nixpkgs.nixlore.dev>
References: <441853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441853#issuecomment-3276182104
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure I have a super clear opinion on whether this is a good thing or not. I dislike `.override` in general for mixing defined public API (feature flags, dependencies explicitly intended to be overridden) and `.overrideAttrs`‐style monkey‐patching. So my initial reaction is a negative “this is exposing even more implementation details of packages”, but… we’re already pretty deep down that hole already.

I do think that not being able to express this kind of thing nicely is a wart of `by-name`.

I wonder about the perf impact.
