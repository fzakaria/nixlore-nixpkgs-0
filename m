From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] NixOS test framework: Add macOS VMs
Date: Tue, 19 Aug 2025 18:52:18 +0000
Message-ID: <429189.c3201863452@nixpkgs.nixlore.dev>
In-Reply-To: <429189@nixpkgs.nixlore.dev>
References: <429189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429189#issuecomment-3201863452
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> properly mimic the open submodules type.

Needing this feels like bad design, but you're right, and it is entirely possible to, for example, implement type checked "Hungarian notation" with this.

> freeformType is nice, but has its problems, with infinite recursion when refering to config.

I guess that's inherently like `attrsOf` instead of `lazyAttrsOf`. Here it is configurable.
[types.record](https://github.com/NixOS/nixpkgs/pull/334680) may be an alternate solution to that problem.

> The same change could also be applied to listOf

Probably best solved by avoiding lists (which are also not overridable, and whose ordering is susceptible to changes in `imports` structure), but it could be done if someone wants to bother with that.
