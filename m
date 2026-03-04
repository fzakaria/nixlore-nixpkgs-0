From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] helix-unwrapped: init at 25.07.1
Date: Wed, 04 Mar 2026 09:41:12 +0000
Message-ID: <496253.c3996374198@nixpkgs.nixlore.dev>
In-Reply-To: <496253@nixpkgs.nixlore.dev>
References: <496253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496253#issuecomment-3996374198
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The problem with this approach is that overriding the grammars would trigger a full rebuild of Helix.

Ok this makes sense, even if it would be a problem only for `helix` variants overridden in a custom way, if we add `helix` (all the grammars) and `helix-unwrapped` (no grammars) to `pkgs/by-name` they will both be built (two times, so there is a potential waste, you are right) but then they will be both available from the cache.

> For now, this is just a first step, so it look duplicated compared to the current Helix packaging.

What if we directly implement this instead? Temporary solutions have the tendency to become definitive, normally I don't like arresting the momentum but here it's not a lot a extra work.

If you want to work on it I would be glad to test and review it as quick as possible, otherwise, if you prefer I can do it myself and you can review it.

However I approve the general implementation in this PR and in your comment above, I would do just a few changes.
