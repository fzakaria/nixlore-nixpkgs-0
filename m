From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `postgresql`: fix overrides being forgotten on `withPackages`
Date: Sat, 14 Feb 2026 21:37:24 +0000
Message-ID: <488692.c3902564031@nixpkgs.nixlore.dev>
In-Reply-To: <488692@nixpkgs.nixlore.dev>
References: <488692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488692#issuecomment-3902564031
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right. I knew there was something about `this`, but I couldn't point it out: The previous `this` construct exposed `callPackage`'s `.override` interface for the `withJIT` and `withoutJIT` modifiers. Just doing `finalPackage` will not have that.

We'll need to revert this (and possibly try again).
