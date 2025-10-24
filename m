From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level/stage: assert no by-name overwrites
Date: Fri, 24 Oct 2025 08:19:04 +0000
Message-ID: <454525.c3441747292@nixpkgs.nixlore.dev>
In-Reply-To: <454525@nixpkgs.nixlore.dev>
References: <454525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454525#issuecomment-3441747292
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried to make this show the `meta.position` of the two cases, but ran into infinite recursion. Sad.

This is probably not even what would be useful. If we're dealing with by-name overrides in all-packages.nix, then *both of these will point to the same package*, that means their `meta.position` will be the *same*.

We might want to show the `builtins.unsafeGetAttrPos` of both *definitions*, aka the line in `all-packages.nix` and... exactly: the other one most likely doesn't have one, because it is in by-name.

I don't think it's worth spending cycles on trying to improve this more than what we have right now, tbh.
