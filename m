From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: add style guide rule for Mad Lib code
Date: Mon, 23 Feb 2026 17:44:26 +0000
Message-ID: <493398.c3946321779@nixpkgs.nixlore.dev>
In-Reply-To: <493398@nixpkgs.nixlore.dev>
References: <493398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493398#issuecomment-3946321779
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It’s pretty pervasively assumed that you can write things like `${somepkg}/lib/foo`, as Nix store object paths can’t contain spaces. I tend to write Bash build snippets in Nix code more defensively than most, but applying this across the board would make a huge part of the tree violate the guidelines, and the churn to address it would be non‐automatable and produce quite noisy code.

There’s also an interaction with structured attributes here; `configureFlags = [ "--with-foo=${lib.escapeShellArg foo}" ];` may be more correct without structured attributes (though spaces will still trip it up), but with structured attributes it becomes wrong and `${foo}` would be correct.

I feel like we’d need smarter templating (a la [JavaScript](https://developer.mozilla.org/en-US/docs/Web/JavaScript/Reference/Template_literals#tagged_templates)) for this to be viable to apply universally. Otherwise I think this goes against idiomatic practice and would require weakening of

> Safe guards should be included even if you believe that a value will never contain anything that needs to be escaped (you might be mistaken, and the situation might change with future code changes).

to exempt at least store objects.
